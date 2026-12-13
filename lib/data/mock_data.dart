import '../models/service.dart';
import '../models/stylist.dart';

const List<Service> mockServices = [
  Service(
    id: 's1',
    name: 'Braids / Long',
    category: 'Tresses',
    description: 'Coiffure idéale pour l’hiver',
    price: 120,
    durationHours: 5,
    rating: 4.8,
    image: 'assets/images/braids_long.png',
  ),
  Service(
    id: 's2',
    name: 'Perruque lace frontale',
    category: 'Perruques',
    description: 'Pose et mise en forme de perruque',
    price: 150,
    durationHours: 3,
    rating: 4.6,
    image: 'assets/images/perruque1.png',
  ),
  Service(
    id: 's3',
    name: 'Soin hydratant',
    category: 'Soins',
    description: 'Soin profond pour cheveux secs',
    price: 60,
    durationHours: 1,
    rating: 4.9,
    image: 'assets/images/soin1.png',
  ),
];

const List<Stylist> mockStylists = [
  Stylist(id: 'c1', name: 'Amina', image: 'assets/images/coiffeuse1.png'),
  Stylist(id: 'c2', name: 'Sarah', image: 'assets/images/coiffeuse2.png'),
  Stylist(id: 'c3', name: 'Linda', image: 'assets/images/coiffeuse3.png'),
];