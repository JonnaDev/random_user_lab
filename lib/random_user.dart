class RandomUser {
  final String fullName;
  final String email;
  final String country;
  final String imageUrl;
  final String phone;        // NUEVO
  final String city;         // NUEVO

  RandomUser({
    required this.fullName,
    required this.email,
    required this.country,
    required this.imageUrl,
    required this.phone,     // NUEVO
    required this.city,      // NUEVO
  });

  factory RandomUser.fromJson(Map<String, dynamic> json) {
    final name = json["name"];
    final location = json["location"];
    final picture = json["picture"];

    final firstName = name["first"];
    final lastName = name["last"];
    final countryName = location["country"];
    final cityName = location["city"];  // NUEVO
    final image = picture["large"];
    final phoneNumber = json["phone"];   // NUEVO

    return RandomUser(
      fullName: "$firstName $lastName",
      email: json["email"],
      country: countryName,
      imageUrl: image,
      phone: phoneNumber,     // NUEVO
      city: cityName,         // NUEVO
    );
  }
}