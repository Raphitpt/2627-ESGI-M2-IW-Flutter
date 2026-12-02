import 'package:nutrifood/models/product.dart';

const _img = 'https://images.openfoodfacts.org/images/products';

final sampleProducts = [
  Product(
    code: '3046920011334',
    name: 'Champs-Élysées',
    brands: 'Lindt',
    quantity: '469 g',
    nutriscoreGrade: 'e',
    imageUrl: 'https://images.openfoodfacts.net/images/products/304/692/001/1334/front_fr.50.200.jpg',
  ),
  Product(
    code: '3017620422003',
    name: 'Nutella',
    brands: 'Ferrero',
    quantity: '400 g',
    nutriscoreGrade: 'e',
    imageUrl: '$_img/301/762/042/2003/front_en.879.200.jpg',
  ),
  Product(
    code: '5449000000996',
    name: 'Coca-Cola Original',
    brands: 'Coca-Cola',
    quantity: '330 ml',
    nutriscoreGrade: 'e',
    imageUrl: '$_img/544/900/000/0996/front_en.1129.200.jpg',
  ),
  Product(
    code: '3068320055008',
    name: 'Evian',
    brands: 'Evian',
    quantity: '50 cl',
    nutriscoreGrade: 'a',
    imageUrl: '$_img/306/832/005/5008/front_en.179.200.jpg',
  ),
  Product(
    code: '3228857000852',
    name: 'Pain de mie 100% mie nature',
    brands: 'Harrys',
    quantity: '500 g',
    nutriscoreGrade: 'c',
    imageUrl: '$_img/322/885/700/0852/front_en.160.200.jpg',
  ),
  Product(
    code: '3175680011480',
    name: 'Sésame',
    brands: 'Gerblé',
    quantity: '230 g',
    nutriscoreGrade: 'c',
    imageUrl: '$_img/317/568/001/1480/front_fr.325.200.jpg',
  ),
  Product(
    code: '3560070048786',
    name: 'Cookies Tout Chocolat',
    brands: 'Carrefour',
    quantity: '200 g',
    nutriscoreGrade: 'e',
    imageUrl: '$_img/356/007/004/8786/front_fr.162.200.jpg',
  ),
  Product(
    code: '8076809513753',
    name: 'Pesto alla Genovese',
    brands: 'Barilla',
    quantity: '190 g',
    nutriscoreGrade: 'e',
    imageUrl: '$_img/807/680/951/3753/front_en.347.200.jpg',
  ),
  Product(
    code: '8000500310427',
    name: 'Biscuits Noisettes et Cacao',
    brands: 'Nutella Biscuits',
    quantity: '304 g',
    nutriscoreGrade: 'e',
    imageUrl: '$_img/800/050/031/0427/front_fr.593.200.jpg',
  ),
  Product(
    code: '5000159484695',
    name: 'Twix glacé',
    brands: 'Twix',
    quantity: '1 g',
    nutriscoreGrade: 'e',
    imageUrl: '$_img/500/015/948/4695/front_fr.85.200.jpg',
  ),
  Product(code: '0000000000000', name: 'Produit sans données'),
];

class FakeProductService {
  Future<List<Product>> fetchProducts() async {
    await Future.delayed(const Duration(seconds: 2));
    // throw Exception('Erreur de test');
    return sampleProducts;
  }
}
