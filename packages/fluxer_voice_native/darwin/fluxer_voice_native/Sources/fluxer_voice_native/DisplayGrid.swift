import Foundation

final class DisplayGrid {
  private static let slotNanos: UInt64 = 1_000_000_000 / 60

  private let lock = NSLock()
  private let show: (Int64) -> Void
  private var views = 0
  private var waiting: Set<Int64> = []

  init(show: @escaping (Int64) -> Void) {
    self.show = show
  }

  func enter() {
    lock.lock()
    views += 1
    lock.unlock()
  }

  func leave(_ view: Int64) {
    lock.lock()
    views -= 1
    waiting.remove(view)
    lock.unlock()
  }

  func pictureArrived(for view: Int64) {
    lock.lock()
    let scheduled = !waiting.isEmpty
    waiting.insert(view)
    let shared = views > 1
    lock.unlock()
    guard !scheduled else {
      return
    }
    if shared {
      DispatchQueue.main.asyncAfter(
        deadline: Self.nextSlot(after: .now()), execute: DispatchWorkItem(block: flush))
    } else {
      DispatchQueue.main.async(execute: flush)
    }
  }

  static func nextSlot(after time: DispatchTime) -> DispatchTime {
    DispatchTime(uptimeNanoseconds: (time.uptimeNanoseconds / slotNanos + 1) * slotNanos)
  }

  private func flush() {
    lock.lock()
    let ready = waiting
    waiting.removeAll(keepingCapacity: true)
    lock.unlock()
    ready.forEach(show)
  }
}
