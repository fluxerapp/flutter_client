// SPDX-License-Identifier: AGPL-3.0-or-later

use std::ffi::c_void;
use std::sync::OnceLock;

use windows::Win32::Foundation::E_NOTIMPL;
use windows::Win32::Media::MediaFoundation::{
    IMFActivate, IMFDXGIDeviceManager, IMFMediaBuffer, IMFMediaType, IMFSample, MF_VERSION,
    MFSTARTUP_LITE, MFT_ENUM_FLAG, MFT_REGISTER_TYPE_INFO,
};
use windows::Win32::System::Com::{
    COINIT_MULTITHREADED, CoInitializeEx, CoTaskMemFree, CoUninitialize,
};
use windows::Win32::System::LibraryLoader::{GetProcAddress, LoadLibraryW};
use windows::core::{Error, GUID, HRESULT, Interface, PCSTR, Result, s, w};

type Create = unsafe extern "system" fn(*mut *mut c_void) -> HRESULT;
type CreateBuffer = unsafe extern "system" fn(u32, *mut *mut c_void) -> HRESULT;
type CreateManager = unsafe extern "system" fn(*mut u32, *mut *mut c_void) -> HRESULT;
type Startup = unsafe extern "system" fn(u32, u32) -> HRESULT;
type EnumTransforms = unsafe extern "system" fn(
    GUID,
    MFT_ENUM_FLAG,
    *const MFT_REGISTER_TYPE_INFO,
    *const MFT_REGISTER_TYPE_INFO,
    *mut *mut Option<IMFActivate>,
    *mut u32,
) -> HRESULT;

pub struct Foundation {
    create_sample: Create,
    create_media_type: Create,
    create_buffer: CreateBuffer,
    create_manager: CreateManager,
    enum_transforms: EnumTransforms,
}

impl Foundation {
    pub fn get() -> Result<&'static Self> {
        static LOADED: OnceLock<Option<Foundation>> = OnceLock::new();
        LOADED
            .get_or_init(|| unsafe { Self::load() }.ok())
            .as_ref()
            .ok_or_else(|| Error::from(E_NOTIMPL))
    }

    unsafe fn load() -> Result<Self> {
        unsafe {
            let library = LoadLibraryW(w!("mfplat.dll"))?;
            let find =
                |name: PCSTR| GetProcAddress(library, name).ok_or_else(|| Error::from(E_NOTIMPL));
            let startup: Startup = std::mem::transmute(find(s!("MFStartup"))?);
            startup(MF_VERSION, MFSTARTUP_LITE).ok()?;
            Ok(Self {
                create_sample: std::mem::transmute::<_, Create>(find(s!("MFCreateSample"))?),
                create_media_type: std::mem::transmute::<_, Create>(find(s!("MFCreateMediaType"))?),
                create_buffer: std::mem::transmute::<_, CreateBuffer>(find(s!(
                    "MFCreateMemoryBuffer"
                ))?),
                create_manager: std::mem::transmute::<_, CreateManager>(find(s!(
                    "MFCreateDXGIDeviceManager"
                ))?),
                enum_transforms: std::mem::transmute::<_, EnumTransforms>(find(s!("MFTEnumEx"))?),
            })
        }
    }

    pub fn media_type(&self) -> Result<IMFMediaType> {
        created(|out| unsafe { (self.create_media_type)(out) })
    }

    pub fn device_manager(&self) -> Result<(IMFDXGIDeviceManager, u32)> {
        let mut token = 0;
        let manager = created(|out| unsafe { (self.create_manager)(&raw mut token, out) })?;
        Ok((manager, token))
    }

    pub fn empty_sample(&self, capacity: u32) -> Result<IMFSample> {
        let sample: IMFSample = created(|out| unsafe { (self.create_sample)(out) })?;
        let buffer = self.buffer(capacity)?;
        unsafe { sample.AddBuffer(&buffer)? };
        Ok(sample)
    }

    pub fn sample(
        &self,
        len: usize,
        time: i64,
        duration: i64,
        fill: impl FnOnce(&mut [u8]),
    ) -> Result<IMFSample> {
        let len = u32::try_from(len).map_err(|_| Error::from(E_NOTIMPL))?;
        let sample: IMFSample = created(|out| unsafe { (self.create_sample)(out) })?;
        let buffer = self.buffer(len)?;
        unsafe {
            let mut start = std::ptr::null_mut();
            buffer.Lock(&raw mut start, None, None)?;
            fill(std::slice::from_raw_parts_mut(start, len as usize));
            buffer.Unlock()?;
            buffer.SetCurrentLength(len)?;
            sample.AddBuffer(&buffer)?;
            sample.SetSampleTime(time)?;
            sample.SetSampleDuration(duration)?;
        }
        Ok(sample)
    }

    fn buffer(&self, len: u32) -> Result<IMFMediaBuffer> {
        created(|out| unsafe { (self.create_buffer)(len, out) })
    }

    pub fn transforms(
        &self,
        category: GUID,
        flags: MFT_ENUM_FLAG,
        input: Option<&MFT_REGISTER_TYPE_INFO>,
        output: Option<&MFT_REGISTER_TYPE_INFO>,
    ) -> Result<Vec<IMFActivate>> {
        let mut list = std::ptr::null_mut();
        let mut count = 0;
        unsafe {
            (self.enum_transforms)(
                category,
                flags,
                input.map_or(std::ptr::null(), std::ptr::from_ref),
                output.map_or(std::ptr::null(), std::ptr::from_ref),
                &raw mut list,
                &raw mut count,
            )
            .ok()?;
            let found = (0..count as usize)
                .filter_map(|index| (*list.add(index)).take())
                .collect();
            CoTaskMemFree(Some(list.cast()));
            Ok(found)
        }
    }
}

fn created<T: Interface>(create: impl FnOnce(*mut *mut c_void) -> HRESULT) -> Result<T> {
    let mut object = std::ptr::null_mut();
    create(&raw mut object).ok()?;
    Ok(unsafe { T::from_raw(object) })
}

pub fn pair(high: u32, low: u32) -> u64 {
    u64::from(high) << 32 | u64::from(low)
}

pub fn split(value: u64) -> (u32, u32) {
    ((value >> 32) as u32, value as u32)
}

pub struct Apartment(bool);

impl Apartment {
    pub fn enter() -> Self {
        Self(unsafe { CoInitializeEx(None, COINIT_MULTITHREADED) }.is_ok())
    }
}

impl Drop for Apartment {
    fn drop(&mut self) {
        if self.0 {
            unsafe { CoUninitialize() };
        }
    }
}
