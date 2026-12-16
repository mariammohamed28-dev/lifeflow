class DataModelOrganization {
  final String name;
  final String address;
  final String phone;
  final String image;

  DataModelOrganization({
    required this.name,
    required this.address,
    required this.phone,
    required this.image,
  });
}

final List<DataModelOrganization> organizations = [
  DataModelOrganization(
    image: "assets/images/blood-bank.png",
    name: "National Blood Transfusion Center",
    address: "Al Agouzah, Giza",
    phone: "0237613117 / 0237620202",
  ),
  DataModelOrganization(
    image: "assets/images/blood-bank.png",
    name: "Abbassia Regional Blood Transfusion Center",
    address: "Abbassia,Cairo",
    phone: "01234567890",
  ),

  DataModelOrganization(
    image: "assets/images/blood-bank.png",
    name: "Cairo University Hospital Blood Bank",
    address: "Cairo University Hospital, Cairo",
    phone: "01234567890",
  ),

  DataModelOrganization(
    image: "assets/images/blood-bank.png",
    name: "Regional Center for Blood Transfusion and plasma Collection",
    address: "987 Corniche El Nil, Cairo",
    phone: "01234567890",
  ),
  DataModelOrganization(
    image: "assets/images/blood-bank.png",
    name: "معامل القوات المسلحة للبحوث الطبية وبنك الدم",
    address: "El Khalifa El-Maamoun, Heliopolis, Cairo",
    phone: "01234567890",
  ),
  DataModelOrganization(
    image: "assets/images/blood-bank.png",
    name: "مركز نقل الدم بمستشفى الدكتور مجدى",
    address: "Dokki, Giza",
    phone: "01234567890",
  ),
  DataModelOrganization(
    image: "assets/images/blood-bank.png",
    name: "Non‑Profit & Organization Blood Donation Spots",
    address: "Al Azbakeya,Cairo",
    phone: "01234567890",
  ),
  DataModelOrganization(
    image: "assets/images/blood-bank.png",
    name: "Al‑Azhar Plasma Donation Center – Nasr City",
    address: "Gamʿat Al‑Azhar, Nasr City, Cairo ",
    phone: "+20221223492",
  ),
  DataModelOrganization(
    image: "assets/images/blood-bank.png",
    name: "National & Regional Blood Banks",
    address: "Alexandria",
    phone: "03‑3923257 / 03‑4951963",
  ),

  DataModelOrganization(
    image: "assets/images/blood-bank.png",
    name: "Red Crescent Blood Bank",
    address: "Alexandria",
    phone: "035030230 / 035030502",
  ),
  DataModelOrganization(
    image: "assets/images/blood-bank.png",
    name: "Regional Blood Bank",
    address: "Mansoura, Dakahlia",
    phone: "050‑2396781 / 050‑2396791",
  ),

  DataModelOrganization(
    image: "assets/images/blood-bank.png",
    name: "Red Crescent Blood Bank ",
    address: "– Gharbia (Tanta)",
    phone: "0403335874 / 0403359990",
  ),
];
