/// Countries offered for the bill-to address (ISO 3166-1 alpha-2). EU members
/// plus the usual neighbours; a value already stored on a draft stays
/// selectable even if it is not listed here.
const invoiceCountryCodes = <String>[
  'NL', 'BE', 'DE', 'FR', 'LU', 'AT', 'BG', 'HR', 'CY', 'CZ', 'DK', 'EE',
  'FI', 'GR', 'HU', 'IE', 'IT', 'LV', 'LT', 'MT', 'PL', 'PT', 'RO', 'SK',
  'SI', 'ES', 'SE', 'CH', 'GB', 'NO', 'US', //
];

const _names = <String, (String en, String nl)>{
  'NL': ('Netherlands', 'Nederland'),
  'BE': ('Belgium', 'België'),
  'DE': ('Germany', 'Duitsland'),
  'FR': ('France', 'Frankrijk'),
  'LU': ('Luxembourg', 'Luxemburg'),
  'AT': ('Austria', 'Oostenrijk'),
  'BG': ('Bulgaria', 'Bulgarije'),
  'HR': ('Croatia', 'Kroatië'),
  'CY': ('Cyprus', 'Cyprus'),
  'CZ': ('Czechia', 'Tsjechië'),
  'DK': ('Denmark', 'Denemarken'),
  'EE': ('Estonia', 'Estland'),
  'FI': ('Finland', 'Finland'),
  'GR': ('Greece', 'Griekenland'),
  'HU': ('Hungary', 'Hongarije'),
  'IE': ('Ireland', 'Ierland'),
  'IT': ('Italy', 'Italië'),
  'LV': ('Latvia', 'Letland'),
  'LT': ('Lithuania', 'Litouwen'),
  'MT': ('Malta', 'Malta'),
  'PL': ('Poland', 'Polen'),
  'PT': ('Portugal', 'Portugal'),
  'RO': ('Romania', 'Roemenië'),
  'SK': ('Slovakia', 'Slowakije'),
  'SI': ('Slovenia', 'Slovenië'),
  'ES': ('Spain', 'Spanje'),
  'SE': ('Sweden', 'Zweden'),
  'CH': ('Switzerland', 'Zwitserland'),
  'GB': ('United Kingdom', 'Verenigd Koninkrijk'),
  'NO': ('Norway', 'Noorwegen'),
  'US': ('United States', 'Verenigde Staten'),
};

/// "Nederland (NL)" / "Netherlands (NL)"; unknown codes show as is.
String invoiceCountryLabel(String code, String lang) {
  final n = _names[code];
  if (n == null) return code;
  return '${lang == 'nl' ? n.$2 : n.$1} ($code)';
}
