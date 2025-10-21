import 'package:json_annotation/json_annotation.dart';

part 'country_code_model.g.dart';

@JsonSerializable(includeIfNull: false, explicitToJson: true)
class CountryCodeModel {
  @JsonKey(name: 'id')
  String? id;

  @JsonKey(name: 'name')
  String? name;

  @JsonKey(name: 'nameFr')
  String? nameFr;

  @JsonKey(name: 'flagUri')
  String? flagUri;

  @JsonKey(name: 'code')
  String? code;

  @JsonKey(name: 'dialCode')
  String? dialCode;

  @JsonKey(includeFromJson: false, includeToJson: false)
  bool isSelected = false;

  CountryCodeModel();

  factory CountryCodeModel.fromJson(Map<String, dynamic> json) =>
      _$CountryCodeModelFromJson(json);

  Map<String, dynamic> toJson() => _$CountryCodeModelToJson(this);

  static CountryCodeModel defaultCountry = CountryCodeModel()
    ..name = 'France'
    ..nameFr = 'France'
    ..code = 'FR'
    ..dialCode = '+33'
    ..flagUri = 'assets/flags/fr.png';

  static List<CountryCodeModel> find(String value) {
    return jsonCountries
        .map((s) => CountryCodeModel()
          ..name = s['name']
          ..nameFr = s['nameFr']
          ..code = s['code']
          ..dialCode = s['dialCode']
          ..flagUri = 'assets/flags/${s['code'].toLowerCase()}.png')
        .where((e) {
      final name = e.name?.toLowerCase() ?? '';
      final dialCode = e.dialCode?.toLowerCase() ?? '';
      return name.contains(value.toLowerCase()) ||
          dialCode.contains(value.toLowerCase());
    }).toList();
  }

  static CountryCodeModel findByDialCode(String countryCode) {
    return jsonCountries
        .map((s) => CountryCodeModel()
          ..name = s['name']
          ..nameFr = s['nameFr']
          ..code = s['code']
          ..dialCode = s['dialCode']
          ..flagUri = 'assets/flags/${s['code'].toLowerCase()}.png')
        .firstWhere((e) {
      return e.dialCode?.replaceFirst('+', '') == countryCode.replaceFirst('+', '');
    }, orElse: () => defaultCountry);
  }

  static String getDialCode(String phoneNumber) {
    final country = jsonCountries
        .map((s) => CountryCodeModel()
          ..name = s['name']
          ..nameFr = s['nameFr']
          ..code = s['code']
          ..dialCode = s['dialCode']
          ..flagUri = 'assets/flags/${s['code'].toLowerCase()}.png')
        .firstWhere((e) {
      return phoneNumber.startsWith(e.dialCode ?? '');
    }, orElse: () => defaultCountry);

    return country.dialCode ?? '';
  }

  static String removeDialCode(String phoneNumber) {
    final country = jsonCountries
        .map((s) => CountryCodeModel()
          ..name = s['name']
          ..nameFr = s['nameFr']
          ..code = s['code']
          ..dialCode = s['dialCode']
          ..flagUri = 'assets/flags/${s['code'].toLowerCase()}.png')
        .firstWhere((e) {
      return phoneNumber.startsWith(e.dialCode ?? '');
    }, orElse: () => defaultCountry);

    return phoneNumber.replaceFirst(country.dialCode ?? '', '');
  }
}

List<Map<String, dynamic>> jsonCountries = [
  {
    "name": "Afghanistan",
    "nameFr": "Afghanistan",
    "dialCode": "+93",
    "code": "AF"
  },
  {
    "name": "Aland Islands",
    "nameFr": "Îles Åland",
    "dialCode": "+358",
    "code": "AX"
  },
  {"name": "Albania", "nameFr": "Albanie", "dialCode": "+355", "code": "AL"},
  {"name": "Algeria", "nameFr": "Algérie", "dialCode": "+213", "code": "DZ"},
  {
    "name": "American Samoa",
    "nameFr": "Samoa américaines",
    "dialCode": "+1684",
    "code": "AS"
  },
  {"name": "Andorra", "nameFr": "Andorre", "dialCode": "+376", "code": "AD"},
  {"name": "Angola", "nameFr": "Angola", "dialCode": "+244", "code": "AO"},
  {"name": "Anguilla", "nameFr": "Anguilla", "dialCode": "+1264", "code": "AI"},
  {
    "name": "Antarctica",
    "nameFr": "Antarctique",
    "dialCode": "+672",
    "code": "AQ"
  },
  {
    "name": "Antigua and Barbuda",
    "nameFr": "Antigua-et-Barbuda",
    "dialCode": "+1268",
    "code": "AG"
  },
  {"name": "Argentina", "nameFr": "Argentine", "dialCode": "+54", "code": "AR"},
  {"name": "Armenia", "nameFr": "Arménie", "dialCode": "+374", "code": "AM"},
  {"name": "Aruba", "nameFr": "Aruba", "dialCode": "+297", "code": "AW"},
  {"name": "Australia", "nameFr": "Australie", "dialCode": "+61", "code": "AU"},
  {"name": "Austria", "nameFr": "Autriche", "dialCode": "+43", "code": "AT"},
  {
    "name": "Azerbaijan",
    "nameFr": "Azerbaïdjan",
    "dialCode": "+994",
    "code": "AZ"
  },
  {"name": "Bahamas", "nameFr": "Bahamas", "dialCode": "+1242", "code": "BS"},
  {"name": "Bahrain", "nameFr": "Bahreïn", "dialCode": "+973", "code": "BH"},
  {
    "name": "Bangladesh",
    "nameFr": "Bangladesh",
    "dialCode": "+880",
    "code": "BD"
  },
  {"name": "Barbados", "nameFr": "Barbade", "dialCode": "+1246", "code": "BB"},
  {
    "name": "Belarus",
    "nameFr": "Biélorussie",
    "dialCode": "+375",
    "code": "BY"
  },
  {"name": "Belgium", "nameFr": "Belgique", "dialCode": "+32", "code": "BE"},
  {"name": "Belize", "nameFr": "Belize", "dialCode": "+501", "code": "BZ"},
  {"name": "Benin", "nameFr": "Bénin", "dialCode": "+229", "code": "BJ"},
  {"name": "Bermuda", "nameFr": "Bermudes", "dialCode": "+1441", "code": "BM"},
  {"name": "Bhutan", "nameFr": "Bhoutan", "dialCode": "+975", "code": "BT"},
  {
    "name": "Bolivia, Plurinational State of",
    "nameFr": "Bolivie",
    "dialCode": "+591",
    "code": "BO"
  },
  {
    "name": "Bosnia and Herzegovina",
    "nameFr": "Bosnie-Herzégovine",
    "dialCode": "+387",
    "code": "BA"
  },
  {"name": "Botswana", "nameFr": "Botswana", "dialCode": "+267", "code": "BW"},
  {"name": "Brazil", "nameFr": "Brésil", "dialCode": "+55", "code": "BR"},
  {
    "name": "British Indian Ocean Territory",
    "nameFr": "Territoire britannique de l'océan Indien",
    "dialCode": "+246",
    "code": "IO"
  },
  {
    "name": "Brunei Darussalam",
    "nameFr": "Brunéi Darussalam",
    "dialCode": "+673",
    "code": "BN"
  },
  {"name": "Bulgaria", "nameFr": "Bulgarie", "dialCode": "+359", "code": "BG"},
  {
    "name": "Burkina Faso",
    "nameFr": "Burkina Faso",
    "dialCode": "+226",
    "code": "BF"
  },
  {"name": "Burundi", "nameFr": "Burundi", "dialCode": "+257", "code": "BI"},
  {"name": "Cambodia", "nameFr": "Cambodge", "dialCode": "+855", "code": "KH"},
  {"name": "Cameroon", "nameFr": "Cameroun", "dialCode": "+237", "code": "CM"},
  {"name": "Canada", "dialCode": "+1", "code": "CA", "nameFr": "Canada"},
  {
    "name": "Cape Verde",
    "dialCode": "+238",
    "code": "CV",
    "nameFr": "Cap-Vert"
  },
  {
    "name": "Cayman Islands",
    "dialCode": "+ 345",
    "code": "KY",
    "nameFr": "Îles Caïmans"
  },
  {
    "name": "Central African Republic",
    "dialCode": "+236",
    "code": "CF",
    "nameFr": "République centrafricaine"
  },
  {"name": "Chad", "dialCode": "+235", "code": "TD", "nameFr": "Tchad"},
  {"name": "Chile", "dialCode": "+56", "code": "CL", "nameFr": "Chili"},
  {"name": "China", "dialCode": "+86", "code": "CN", "nameFr": "Chine"},
  {
    "name": "Christmas Island",
    "dialCode": "+61",
    "code": "CX",
    "nameFr": "Île Christmas"
  },
  {
    "name": "Cocos (Keeling) Islands",
    "dialCode": "+61",
    "code": "CC",
    "nameFr": "Îles Cocos"
  },
  {"name": "Colombia", "dialCode": "+57", "code": "CO", "nameFr": "Colombie"},
  {"name": "Comoros", "dialCode": "+269", "code": "KM", "nameFr": "Comores"},
  {"name": "Congo", "dialCode": "+242", "code": "CG", "nameFr": "Congo"},
  {
    "name": "Congo, The Democratic Republic of the Congo",
    "dialCode": "+243",
    "code": "CD",
    "nameFr": "République démocratique du Congo"
  },
  {
    "name": "Cook Islands",
    "dialCode": "+682",
    "code": "CK",
    "nameFr": "Îles Cook"
  },
  {
    "name": "Costa Rica",
    "dialCode": "+506",
    "code": "CR",
    "nameFr": "Costa Rica"
  },
  {
    "name": "Cote d'Ivoire",
    "dialCode": "+225",
    "code": "CI",
    "nameFr": "Côte d'Ivoire"
  },
  {"name": "Croatia", "dialCode": "+385", "code": "HR", "nameFr": "Croatie"},
  {"name": "Cuba", "dialCode": "+53", "code": "CU", "nameFr": "Cuba"},
  {"name": "Cyprus", "dialCode": "+357", "code": "CY", "nameFr": "Chypre"},
  {
    "name": "Czech Republic",
    "dialCode": "+420",
    "code": "CZ",
    "nameFr": "République tchèque"
  },
  {"name": "Denmark", "dialCode": "+45", "code": "DK", "nameFr": "Danemark"},
  {"name": "Djibouti", "dialCode": "+253", "code": "DJ", "nameFr": "Djibouti"},
  {
    "name": "Dominica",
    "dialCode": "+1767",
    "code": "DM",
    "nameFr": "Dominique"
  },
  {
    "name": "Dominican Republic",
    "dialCode": "+1849",
    "code": "DOR",
    "nameFr": "République dominicaine"
  },
  {"name": "Ecuador", "dialCode": "+593", "code": "EC", "nameFr": "Équateur"},
  {"name": "Egypt", "dialCode": "+20", "code": "EG", "nameFr": "Égypte"},
  {
    "name": "El Salvador",
    "dialCode": "+503",
    "code": "SV",
    "nameFr": "Salvador"
  },
  {
    "name": "Equatorial Guinea",
    "dialCode": "+240",
    "code": "GQ",
    "nameFr": "Guinée équatoriale"
  },
  {"name": "Eritrea", "dialCode": "+291", "code": "ER", "nameFr": "Érythrée"},
  {"name": "Estonia", "dialCode": "+372", "code": "EE", "nameFr": "Estonie"},
  {"name": "Ethiopia", "dialCode": "+251", "code": "ET", "nameFr": "Éthiopie"},
  {
    "name": "Falkland Islands (Malvinas)",
    "dialCode": "+500",
    "code": "FK",
    "nameFr": "Îles Malouines"
  },
  {
    "name": "Faroe Islands",
    "dialCode": "+298",
    "code": "FO",
    "nameFr": "Îles Féroé"
  },
  {"name": "Fiji", "dialCode": "+679", "code": "FJ", "nameFr": "Fidji"},
  {"name": "Finland", "dialCode": "+358", "code": "FI", "nameFr": "Finlande"},
  {"name": "France", "dialCode": "+33", "code": "FR", "nameFr": "France"},
  {
    "name": "French Guiana",
    "dialCode": "+594",
    "code": "GF",
    "nameFr": "Guyane française"
  },
  {
    "name": "French Polynesia",
    "dialCode": "+689",
    "code": "PF",
    "nameFr": "Polynésie française"
  },
  {"name": "Gabon", "dialCode": "+241", "code": "GA", "nameFr": "Gabon"},
  {"name": "Gambia", "dialCode": "+220", "code": "GM", "nameFr": "Gambie"},
  {"name": "Georgia", "dialCode": "+995", "code": "GE", "nameFr": "Géorgie"},
  {"name": "Germany", "dialCode": "+49", "code": "DE", "nameFr": "Allemagne"},
  {"name": "Ghana", "dialCode": "+233", "code": "GH", "nameFr": "Ghana"},
  {
    "name": "Gibraltar",
    "dialCode": "+350",
    "code": "GI",
    "nameFr": "Gibraltar"
  },
  {"name": "Greece", "dialCode": "+30", "code": "GR", "nameFr": "Grèce"},
  {
    "name": "Greenland",
    "dialCode": "+299",
    "code": "GL",
    "nameFr": "Groenland"
  },
  {"name": "Grenada", "dialCode": "+1473", "code": "GD", "nameFr": "Grenade"},
  {
    "name": "Guadeloupe",
    "dialCode": "+590",
    "code": "GP",
    "nameFr": "Guadeloupe"
  },
  {"name": "Guam", "dialCode": "+1671", "code": "GU", "nameFr": "Guam"},
  {
    "name": "Guatemala",
    "dialCode": "+502",
    "code": "GT",
    "nameFr": "Guatemala"
  },
  {"name": "Guernsey", "dialCode": "+44", "code": "GG", "nameFr": "Guernesey"},
  {"name": "Guinea", "dialCode": "+224", "code": "GN", "nameFr": "Guinée"},
  {
    "name": "Guinea-Bissau",
    "dialCode": "+245",
    "code": "GW",
    "nameFr": "Guinée-Bissau"
  },
  {"name": "Guyana", "dialCode": "+595", "code": "GY", "nameFr": "Guyana"},
  {"name": "Haiti", "dialCode": "+509", "code": "HT", "nameFr": "Haïti"},
  {
    "name": "Holy See (Vatican City State)",
    "dialCode": "+379",
    "code": "VA",
    "nameFr": "Saint-Siège (État de la Cité du Vatican)"
  },
  {"name": "Honduras", "dialCode": "+504", "code": "HN", "nameFr": "Honduras"},
  {
    "name": "Hong Kong",
    "dialCode": "+852",
    "code": "HK",
    "nameFr": "Hong Kong"
  },
  {"name": "Hungary", "dialCode": "+36", "code": "HU", "nameFr": "Hongrie"},
  {"name": "Iceland", "dialCode": "+354", "code": "ISE", "nameFr": "Islande"},
  {"name": "India", "dialCode": "+91", "code": "IND", "nameFr": "Inde"},
  {"name": "Indonesia", "dialCode": "+62", "code": "ID", "nameFr": "Indonésie"},
  {
    "name": "Iran, Islamic Republic of Persian Gulf",
    "dialCode": "+98",
    "code": "IR",
    "nameFr": "Iran, République islamique d'Iran"
  },
  {"name": "Iraq", "dialCode": "+964", "code": "IQ", "nameFr": "Irak"},
  {"name": "Ireland", "dialCode": "+353", "code": "IE", "nameFr": "Irlande"},
  {
    "name": "Isle of Man",
    "dialCode": "+44",
    "code": "IM",
    "nameFr": "Île de Man"
  },
  {"name": "Israel", "dialCode": "+972", "code": "IL", "nameFr": "Israël"},
  {"name": "Italy", "dialCode": "+39", "code": "IT", "nameFr": "Italie"},
  {"name": "Jamaica", "dialCode": "+1876", "code": "JM", "nameFr": "Jamaïque"},
  {"name": "Japan", "dialCode": "+81", "code": "JP", "nameFr": "Japon"},
  {"name": "Jersey", "dialCode": "+44", "code": "JE", "nameFr": "Jersey"},
  {"name": "Jordan", "dialCode": "+962", "code": "JO", "nameFr": "Jordanie"},
  {
    "name": "Kazakhstan",
    "dialCode": "+77",
    "code": "KZ",
    "nameFr": "Kazakhstan"
  },
  {"name": "Kenya", "dialCode": "+254", "code": "KE", "nameFr": "Kenya"},
  {"name": "Kiribati", "dialCode": "+686", "code": "KI", "nameFr": "Kiribati"},
  {
    "name": "Korea, Democratic People's Republic of Korea",
    "dialCode": "+850",
    "code": "KP",
    "nameFr": "Corée du Nord"
  },
  {
    "name": "Korea, Republic of South Korea",
    "dialCode": "+82",
    "code": "KR",
    "nameFr": "Corée du Sud"
  },
  {"name": "Kuwait", "dialCode": "+965", "code": "KW", "nameFr": "Koweït"},
  {
    "name": "Kyrgyzstan",
    "dialCode": "+996",
    "code": "KG",
    "nameFr": "Kirghizistan"
  },
  {"name": "Laos", "dialCode": "+856", "code": "LA", "nameFr": "Laos"},
  {"name": "Latvia", "dialCode": "+371", "code": "LV", "nameFr": "Lettonie"},
  {"name": "Lebanon", "dialCode": "+961", "code": "LB", "nameFr": "Liban"},
  {"name": "Lesotho", "dialCode": "+266", "code": "LS", "nameFr": "Lesotho"},
  {"name": "Liberia", "dialCode": "+231", "code": "LR", "nameFr": "Libéria"},
  {
    "name": "Libyan Arab Jamahiriya",
    "dialCode": "+218",
    "code": "LY",
    "nameFr": "Libye"
  },
  {
    "name": "Liechtenstein",
    "dialCode": "+423",
    "code": "LI",
    "nameFr": "Liechtenstein"
  },
  {"name": "Lithuania", "dialCode": "+370", "code": "LT", "nameFr": "Lituanie"},
  {
    "name": "Luxembourg",
    "dialCode": "+352",
    "code": "LU",
    "nameFr": "Luxembourg"
  },
  {"name": "Macao", "dialCode": "+853", "code": "MO", "nameFr": "Macao"},
  {
    "name": "Macedonia",
    "dialCode": "+389",
    "code": "MK",
    "nameFr": "Macédoine"
  },
  {
    "name": "Madagascar",
    "dialCode": "+261",
    "code": "MG",
    "nameFr": "Madagascar"
  },
  {"name": "Malawi", "dialCode": "+265", "code": "MW", "nameFr": "Malawi"},
  {"name": "Malaysia", "dialCode": "+60", "code": "MY", "nameFr": "Malaisie"},
  {"name": "Maldives", "dialCode": "+960", "code": "MV", "nameFr": "Maldives"},
  {"name": "Mali", "dialCode": "+223", "code": "ML", "nameFr": "Mali"},
  {"name": "Malta", "dialCode": "+356", "code": "MT", "nameFr": "Malte"},
  {
    "name": "Marshall Islands",
    "dialCode": "+692",
    "code": "MH",
    "nameFr": "Îles Marshall"
  },
  {
    "name": "Martinique",
    "dialCode": "+596",
    "code": "MQ",
    "nameFr": "Martinique"
  },
  {
    "name": "Mauritania",
    "dialCode": "+222",
    "code": "MR",
    "nameFr": "Mauritanie"
  },
  {"name": "Mauritius", "dialCode": "+230", "code": "MU", "nameFr": "Maurice"},
  {"name": "Mayotte", "dialCode": "+262", "code": "YT", "nameFr": "Mayotte"},
  {"name": "Mexico", "dialCode": "+52", "code": "MX", "nameFr": "Mexique"},
  {
    "name": "Micronesia, Federated States of Micronesia",
    "dialCode": "+691",
    "code": "FM",
    "nameFr": "Micronésie"
  },
  {"name": "Moldova", "dialCode": "+373", "code": "MD", "nameFr": "Moldavie"},
  {"name": "Monaco", "dialCode": "+377", "code": "MC", "nameFr": "Monaco"},
  {"name": "Mongolia", "dialCode": "+976", "code": "MN", "nameFr": "Mongolie"},
  {
    "name": "Montenegro",
    "dialCode": "+382",
    "code": "ME",
    "nameFr": "Monténégro"
  },
  {
    "name": "Montserrat",
    "dialCode": "+1664",
    "code": "MS",
    "nameFr": "Montserrat"
  },
  {"name": "Morocco", "dialCode": "+212", "code": "MA", "nameFr": "Maroc"},
  {
    "name": "Mozambique",
    "dialCode": "+258",
    "code": "MZ",
    "nameFr": "Mozambique"
  },
  {"name": "Myanmar", "dialCode": "+95", "code": "MM", "nameFr": "Myanmar"},
  {"name": "Namibia", "dialCode": "+264", "code": "NA", "nameFr": "Namibie"},
  {"name": "Nauru", "dialCode": "+674", "code": "NR", "nameFr": "Nauru"},
  {"name": "Nepal", "dialCode": "+977", "code": "NP", "nameFr": "Népal"},
  {
    "name": "Netherlands",
    "dialCode": "+31",
    "code": "NL",
    "nameFr": "Pays-Bas"
  },
  {
    "name": "Netherlands Antilles",
    "dialCode": "+599",
    "code": "AN",
    "nameFr": "Antilles néerlandaises"
  },
  {
    "name": "New Caledonia",
    "dialCode": "+687",
    "code": "NC",
    "nameFr": "Nouvelle-Calédonie"
  },
  {
    "name": "New Zealand",
    "dialCode": "+64",
    "code": "NZ",
    "nameFr": "Nouvelle-Zélande"
  },
  {
    "name": "Nicaragua",
    "dialCode": "+505",
    "code": "NI",
    "nameFr": "Nicaragua"
  },
  {"name": "Niger", "dialCode": "+227", "code": "NE", "nameFr": "Niger"},
  {"name": "Nigeria", "dialCode": "+234", "code": "NG", "nameFr": "Nigéria"},
  {"name": "Niue", "dialCode": "+683", "code": "NU", "nameFr": "Nioué"},
  {
    "name": "Norfolk Island",
    "dialCode": "+672",
    "code": "NF",
    "nameFr": "Île Norfolk"
  },
  {
    "name": "Northern Mariana Islands",
    "dialCode": "+1670",
    "code": "MP",
    "nameFr": "Îles Mariannes du Nord"
  },
  {"name": "Norway", "dialCode": "+47", "code": "NO", "nameFr": "Norvège"},
  {"name": "Oman", "dialCode": "+968", "code": "OM", "nameFr": "Oman"},
  {"name": "Pakistan", "dialCode": "+92", "code": "PK", "nameFr": "Pakistan"},
  {"name": "Palau", "dialCode": "+680", "code": "PW", "nameFr": "Palaos"},
  {
    "name": "Palestinian Territory, Occupied",
    "dialCode": "+970",
    "code": "PS",
    "nameFr": "Territoire palestinien occupé"
  },
  {"name": "Panama", "dialCode": "+507", "code": "PA", "nameFr": "Panama"},
  {
    "name": "Papua New Guinea",
    "nameFr": "Papouasie-Nouvelle-Guinée",
    "dialCode": "+675",
    "code": "PG"
  },
  {"name": "Paraguay", "nameFr": "Paraguay", "dialCode": "+595", "code": "PY"},
  {"name": "Peru", "nameFr": "Pérou", "dialCode": "+51", "code": "PE"},
  {
    "name": "Philippines",
    "nameFr": "Philippines",
    "dialCode": "+63",
    "code": "PH"
  },
  {"name": "Pitcairn", "nameFr": "Pitcairn", "dialCode": "+872", "code": "PN"},
  {"name": "Poland", "nameFr": "Pologne", "dialCode": "+48", "code": "PL"},
  {"name": "Portugal", "nameFr": "Portugal", "dialCode": "+351", "code": "PT"},
  {
    "name": "Puerto Rico",
    "nameFr": "Porto Rico",
    "dialCode": "+1939",
    "code": "PR"
  },
  {"name": "Qatar", "nameFr": "Qatar", "dialCode": "+974", "code": "QA"},
  {"name": "Romania", "nameFr": "Roumanie", "dialCode": "+40", "code": "RO"},
  {"name": "Russia", "nameFr": "Russie", "dialCode": "+7", "code": "RU"},
  {"name": "Rwanda", "nameFr": "Rwanda", "dialCode": "+250", "code": "RW"},
  {"name": "Reunion", "nameFr": "La Réunion", "dialCode": "+262", "code": "RE"},
  {
    "name": "Saint Barthelemy",
    "nameFr": "Saint-Barthélemy",
    "dialCode": "+590",
    "code": "BL"
  },
  {
    "name": "Saint Helena, Ascension and Tristan Da Cunha",
    "nameFr": "Sainte-Hélène, Ascension et Tristan da Cunha",
    "dialCode": "+290",
    "code": "SH"
  },
  {
    "name": "Saint Kitts and Nevis",
    "nameFr": "Saint-Christophe-et-Niévès",
    "dialCode": "+1869",
    "code": "KN"
  },
  {
    "name": "Saint Lucia",
    "nameFr": "Sainte-Lucie",
    "dialCode": "+1758",
    "code": "LC"
  },
  {
    "name": "Saint Martin",
    "nameFr": "Saint-Martin",
    "dialCode": "+590",
    "code": "MF"
  },
  {
    "name": "Saint Pierre and Miquelon",
    "nameFr": "Saint-Pierre-et-Miquelon",
    "dialCode": "+508",
    "code": "PM"
  },
  {
    "name": "Saint Vincent and the Grenadines",
    "nameFr": "Saint-Vincent-et-les-Grenadines",
    "dialCode": "+1784",
    "code": "VC"
  },
  {"name": "Samoa", "nameFr": "Samoa", "dialCode": "+685", "code": "WS"},
  {
    "name": "San Marino",
    "nameFr": "Saint-Marin",
    "dialCode": "+378",
    "code": "SM"
  },
  {
    "name": "Sao Tome and Principe",
    "nameFr": "Sao Tomé-et-Principe",
    "dialCode": "+239",
    "code": "ST"
  },
  {
    "name": "Saudi Arabia",
    "nameFr": "Arabie Saoudite",
    "dialCode": "+966",
    "code": "SA"
  },
  {"name": "Senegal", "nameFr": "Sénégal", "dialCode": "+221", "code": "SN"},
  {"name": "Serbia", "nameFr": "Serbie", "dialCode": "+381", "code": "RS"},
  {
    "name": "Seychelles",
    "nameFr": "Seychelles",
    "dialCode": "+248",
    "code": "SC"
  },
  {
    "name": "Sierra Leone",
    "nameFr": "Sierra Leone",
    "dialCode": "+232",
    "code": "SL"
  },
  {"name": "Singapore", "nameFr": "Singapour", "dialCode": "+65", "code": "SG"},
  {"name": "Slovakia", "nameFr": "Slovaquie", "dialCode": "+421", "code": "SK"},
  {"name": "Slovenia", "nameFr": "Slovénie", "dialCode": "+386", "code": "SI"},
  {
    "name": "Solomon Islands",
    "nameFr": "Îles Salomon",
    "dialCode": "+677",
    "code": "SB"
  },
  {"name": "Somalia", "nameFr": "Somalie", "dialCode": "+252", "code": "SO"},
  {
    "name": "South Africa",
    "nameFr": "Afrique du Sud",
    "dialCode": "+27",
    "code": "ZA"
  },
  {
    "name": "South Sudan",
    "nameFr": "Soudan du Sud",
    "dialCode": "+211",
    "code": "SS"
  },
  {
    "name": "South Georgia and the South Sandwich Islands",
    "nameFr": "Géorgie du Sud et les îles Sandwich du Sud",
    "dialCode": "+500",
    "code": "GS"
  },
  {"name": "Spain", "nameFr": "Espagne", "dialCode": "+34", "code": "ES"},
  {"name": "Sri Lanka", "nameFr": "Sri Lanka", "dialCode": "+94", "code": "LK"},
  {"name": "Sudan", "nameFr": "Soudan", "dialCode": "+249", "code": "SD"},
  {"name": "Suriname", "nameFr": "Suriname", "dialCode": "+597", "code": "SR"},
  {
    "name": "Svalbard and Jan Mayen",
    "nameFr": "Svalbard et Jan Mayen",
    "dialCode": "+47",
    "code": "SJ"
  },
  {
    "name": "Swaziland",
    "nameFr": "Swaziland",
    "dialCode": "+268",
    "code": "SZ"
  },
  {"name": "Sweden", "nameFr": "Suède", "dialCode": "+46", "code": "SE"},
  {"name": "Switzerland", "nameFr": "Suisse", "dialCode": "+41", "code": "CH"},
  {
    "name": "Syrian Arab Republic",
    "nameFr": "République arabe syrienne",
    "dialCode": "+963",
    "code": "SY"
  },
  {"name": "Taiwan", "nameFr": "Taïwan", "dialCode": "+886", "code": "TW"},
  {
    "name": "Tajikistan",
    "nameFr": "Tadjikistan",
    "dialCode": "+992",
    "code": "TJ"
  },
  {
    "name": "Tanzania, United Republic of Tanzania",
    "nameFr": "Tanzanie, République-Unie de Tanzanie",
    "dialCode": "+255",
    "code": "TZ"
  },
  {"name": "Thailand", "nameFr": "Thaïlande", "dialCode": "+66", "code": "TH"},
  {
    "name": "Timor-Leste",
    "nameFr": "Timor-Leste",
    "dialCode": "+670",
    "code": "TL"
  },
  {"name": "Togo", "nameFr": "Togo", "dialCode": "+228", "code": "TG"},
  {"name": "Tokelau", "nameFr": "Tokelau", "dialCode": "+690", "code": "TK"},
  {"name": "Tonga", "nameFr": "Tonga", "dialCode": "+676", "code": "TO"},
  {
    "name": "Trinidad and Tobago",
    "nameFr": "Trinité-et-Tobago",
    "dialCode": "+1868",
    "code": "TT"
  },
  {"name": "Tunisia", "nameFr": "Tunisie", "dialCode": "+216", "code": "TN"},
  {"name": "Turkey", "nameFr": "Turquie", "dialCode": "+90", "code": "TR"},
  {
    "name": "Turkmenistan",
    "nameFr": "Turkménistan",
    "dialCode": "+993",
    "code": "TM"
  },
  {
    "name": "Turks and Caicos Islands",
    "nameFr": "Îles Turques-et-Caïques",
    "dialCode": "+1649",
    "code": "TC"
  },
  {"name": "Tuvalu", "nameFr": "Tuvalu", "dialCode": "+688", "code": "TV"},
  {"name": "Uganda", "nameFr": "Ouganda", "dialCode": "+256", "code": "UG"},
  {"name": "Ukraine", "nameFr": "Ukraine", "dialCode": "+380", "code": "UA"},
  {
    "name": "United Arab Emirates",
    "nameFr": "Émirats arabes unis",
    "dialCode": "+971",
    "code": "AE"
  },
  {
    "name": "United Kingdom",
    "nameFr": "Royaume-Uni",
    "dialCode": "+44",
    "code": "GB"
  },
  {
    "name": "United States",
    "nameFr": "États-Unis",
    "dialCode": "+1",
    "code": "US"
  },
  {"name": "Uruguay", "nameFr": "Uruguay", "dialCode": "+598", "code": "UY"},
  {
    "name": "Uzbekistan",
    "nameFr": "Ouzbékistan",
    "dialCode": "+998",
    "code": "UZ"
  },
  {"name": "Vanuatu", "nameFr": "Vanuatu", "dialCode": "+678", "code": "VU"},
  {
    "name": "Venezuela, Bolivarian Republic of Venezuela",
    "nameFr": "Venezuela, République bolivarienne du Venezuela",
    "dialCode": "+58",
    "code": "VE"
  },
  {"name": "Vietnam", "nameFr": "Viêt Nam", "dialCode": "+84", "code": "VN"},
  {
    "name": "Virgin Islands, British",
    "nameFr": "Îles Vierges britanniques",
    "dialCode": "+1284",
    "code": "VG"
  },
  {
    "name": "Virgin Islands, U.S.",
    "nameFr": "Îles Vierges des États-Unis",
    "dialCode": "+1340",
    "code": "VI"
  },
  {
    "name": "Wallis and Futuna",
    "nameFr": "Wallis-et-Futuna",
    "dialCode": "+681",
    "code": "WF"
  },
  {"name": "Yemen", "nameFr": "Yémen", "dialCode": "+967", "code": "YE"},
  {"name": "Zambia", "nameFr": "Zambie", "dialCode": "+260", "code": "ZM"},
  {"name": "Zimbabwe", "nameFr": "Zimbabwe", "dialCode": "+263", "code": "ZW"}
];
