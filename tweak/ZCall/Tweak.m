// ZCall 1.2 — deprecated safe no-op. Call island merged into ZPill 3.0.
// This package intentionally does nothing: no UI, no observers, no
// private API. Updating ZCall removes the old crashing code.
// Install ZPill for the merged smart pill + Dynamic Island + calls.
__attribute__((constructor)) static void ZCallDeprecatedInit(void) {}
