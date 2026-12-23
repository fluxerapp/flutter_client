use std::ffi::c_float;
use std::panic::{catch_unwind, AssertUnwindSafe};

use df::tract::{DfParams, DfTract, ReduceMask, RuntimeParams};
use ndarray::{ArrayView2, ArrayViewMut2};

const EXPECTED_HOP_SIZE: usize = 480;

pub struct FnfDeepFilter {
    template: DfTract,
    active: DfTract,
}

impl FnfDeepFilter {
    fn new() -> Option<Self> {
        let params = DfParams::default();
        let runtime = RuntimeParams::default_with_ch(1)
            .with_atten_lim(100.0)
            .with_thresholds(-10.0, 35.0, 35.0)
            .with_post_filter(0.02)
            .with_mask_reduce(ReduceMask::MAX);
        let template = DfTract::new(params, &runtime).ok()?;
        if template.hop_size != EXPECTED_HOP_SIZE {
            return None;
        }
        let active = template.clone();
        Some(Self { template, active })
    }
}

#[no_mangle]
pub extern "C" fn fnf_df_create() -> *mut FnfDeepFilter {
    match catch_unwind(FnfDeepFilter::new) {
        Ok(Some(state)) => Box::into_raw(Box::new(state)),
        _ => std::ptr::null_mut(),
    }
}

#[no_mangle]
pub unsafe extern "C" fn fnf_df_frame_size() -> usize {
    EXPECTED_HOP_SIZE
}

#[no_mangle]
pub unsafe extern "C" fn fnf_df_reset(state: *mut FnfDeepFilter) {
    if state.is_null() {
        return;
    }
    let _ = catch_unwind(AssertUnwindSafe(|| {
        let df = &mut *state;
        df.active = df.template.clone();
    }));
}

#[no_mangle]
pub unsafe extern "C" fn fnf_df_process_frame(
    state: *mut FnfDeepFilter,
    input: *const c_float,
    output: *mut c_float,
) -> c_float {
    if state.is_null() || input.is_null() || output.is_null() {
        return f32::NAN;
    }
    let result = catch_unwind(AssertUnwindSafe(|| {
        let df = &mut *state;
        let in_slice = std::slice::from_raw_parts(input, EXPECTED_HOP_SIZE);
        let out_slice = std::slice::from_raw_parts_mut(output, EXPECTED_HOP_SIZE);
        let in_view = ArrayView2::from_shape((1, EXPECTED_HOP_SIZE), in_slice).ok()?;
        let out_view = ArrayViewMut2::from_shape((1, EXPECTED_HOP_SIZE), out_slice).ok()?;
        df.active.process(in_view, out_view).ok()
    }));
    match result {
        Ok(Some(lsnr)) => lsnr,
        _ => f32::NAN,
    }
}

#[no_mangle]
pub unsafe extern "C" fn fnf_df_destroy(state: *mut FnfDeepFilter) {
    if state.is_null() {
        return;
    }
    let _ = catch_unwind(AssertUnwindSafe(|| {
        drop(Box::from_raw(state));
    }));
}
