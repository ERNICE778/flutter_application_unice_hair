class Service {
  final String id;
  final String name;
  final String category; // Tresses, Perruques, Soins
  final String description;
  final double price;
  final int durationHours;
  final double rating;
  final String image;

  const Service({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.price,
    required this.durationHours,
    required this.rating,
    required this.image,
  });
}