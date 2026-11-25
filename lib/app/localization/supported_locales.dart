/// The language codes the app ships copy for (EN/AR/TR).
///
/// Lives in the app layer so presentation does not import `data/` for a
/// constant (audit 7b); the data-layer store reads the same set.
const Set<String> supportedLocaleCodes = <String>{'en', 'ar', 'tr'};
