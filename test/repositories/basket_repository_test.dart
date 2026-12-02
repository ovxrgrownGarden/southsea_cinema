import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/basket_item.dart';
import 'package:southsea_cinema/models/movie.dart';
import 'package:southsea_cinema/repositories/basket_repository.dart';

const Movie testMovie1 = Movie(
  id: 'test-one',
  title: 'Test Film One',
  synopsis: 'A test film.',
  ageRating: 'PG',
  screeningTime: '18:00',
  price: 10.0,
  posterPath: 'assets/images/the_bad_guys_movie_poster.jpg',
);

const Movie testMovie2 = Movie(
  id: 'test-two',
  title: 'Test Film Two',
  synopsis: 'Another test film.',
  ageRating: '12A',
  screeningTime: '20:30',
  price: 6.0,
  posterPath: 'assets/images/the_bad_guys_movie_poster.jpg',
);

void main() {
  setUp(() {
    BasketRepository.instance.clear();
  });

  group('BasketRepository', () {
    test('starts empty with zero totals', () {
      final BasketRepository basket = BasketRepository.instance;
      expect(basket.getItems(), isEmpty);
      expect(basket.getTotalTickets(), 0);
      expect(basket.getTotal(), 0.0);
    });

    test('adds tickets and calculates the total', () {
      final BasketRepository basket = BasketRepository.instance;
      basket.addItem(const BasketItem(movie: testMovie1, quantity: 2));
      basket.addItem(const BasketItem(movie: testMovie2, quantity: 1));

      expect(basket.getItems().length, 2);
      expect(basket.getTotalTickets(), 3);
      expect(basket.getTotal(), 26.0);
    });

    test('removes a ticket line by index', () {
      final BasketRepository basket = BasketRepository.instance;
      basket.addItem(const BasketItem(movie: testMovie1, quantity: 1));
      basket.addItem(const BasketItem(movie: testMovie2, quantity: 1));

      basket.removeItem(0);

      expect(basket.getItems().length, 1);
      expect(basket.getItems().first.movie.title, 'Test Film Two');
      expect(basket.getTotal(), 6.0);
    });

    test('ignores removal of an invalid index', () {
      final BasketRepository basket = BasketRepository.instance;
      basket.addItem(const BasketItem(movie: testMovie1, quantity: 1));

      basket.removeItem(5);
      basket.removeItem(-1);

      expect(basket.getItems().length, 1);
    });

    test('clear empties the basket', () {
      final BasketRepository basket = BasketRepository.instance;
      basket.addItem(const BasketItem(movie: testMovie1, quantity: 3));

      basket.clear();

      expect(basket.getItems(), isEmpty);
      expect(basket.getTotal(), 0.0);
    });

    test('getItems returns an unmodifiable list', () {
      final BasketRepository basket = BasketRepository.instance;
      basket.addItem(const BasketItem(movie: testMovie1, quantity: 1));

      expect(
        () => basket.getItems().add(
              const BasketItem(movie: testMovie2, quantity: 1),
            ),
        throwsUnsupportedError,
      );
    });
  });
}
