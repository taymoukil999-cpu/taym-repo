// ZCallRecord 1.1 — deprecated safe no-op. 1.0 caused Safe Mode on
// taym's 6s Plus (iOS 15.8.8): it created a SpringBoard window at
// startup and dlopen'd AVFoundation in SpringBoard. This package
// intentionally does nothing: no UI, no observers, no dlopen, no
// private API. Updating removes the crashing code.
__attribute__((constructor)) static void ZCallRecordDeprecatedInit(void) {}
