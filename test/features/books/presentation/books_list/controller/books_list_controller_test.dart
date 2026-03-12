import 'package:flutter_test/flutter_test.dart';
import 'package:kutbi/features/books/domain/models/book.dart';
import 'package:kutbi/features/books/domain/usecases/books_list/get_new_books_usecase.dart';
import 'package:kutbi/features/books/presentation/books_list/controller/books_list_controller.dart';
import 'package:kutbi/features/books/presentation/books_list/state/books_list_state.dart';
import 'package:mocktail/mocktail.dart';

class GetNewBooksUseCaseMock extends Mock implements GetNewBooksUseCase {}

void main() {
  late GetNewBooksUseCaseMock useCaseMock;
  late BooksListController controller;

  setUp(() {
    useCaseMock = GetNewBooksUseCaseMock();
    when(() => useCaseMock()).thenAnswer((_) async => []);
    controller = BooksListController(getNewBooksUseCase: useCaseMock);
  });

  tearDown(() {
    controller.close();
  });

  group('BooksListController', () {
    final testBook = Book(
      id: '123',
      title: 'Test title',
      subTitle: 'Test subTitle',
      authors: 'Test authors',
      publisher: 'Test publisher',
      pages: '100',
      year: '2026',
      rating: '5',
      desc: 'Test desc',
      price: '\$25',
      imageUrl: '',
      url: '',
    );

    test('initial state should be Initial', () {
      expect(controller.state, isA<Initial>());
    });

    test('getNewBooks should emit Loading then Loaded on success', () async {
      when(() => useCaseMock()).thenAnswer((_) async => [testBook]);

      final states = <BooksListState>[];
      controller.stream.listen(states.add);

      await controller.getNewBooks();

      expect(states.any((s) => s is Loading), isTrue);
      expect(states.last, isA<Loaded>());
      expect((states.last as Loaded).books, [testBook]);
    });

    test('getNewBooks should emit Loading then Failure on error', () async {
      when(() => useCaseMock()).thenThrow(Exception('Error'));

      final states = <BooksListState>[];
      controller.stream.listen(states.add);

      await controller.getNewBooks();

      expect(states.any((s) => s is Loading), isTrue);
      expect(states.last, isA<Failure>());
      expect((states.last as Failure).message, 'Failed to fetch books');
    });

    test(
      'getNewBooks with isRefreshing=true should not emit Loading',
      () async {
        when(() => useCaseMock()).thenAnswer((_) async => [testBook]);

        await controller.getNewBooks(); // Wait for initial fetch

        // Reset mock to spy on subsequent call
        clearInteractions(useCaseMock);
        when(() => useCaseMock()).thenAnswer((_) async => []);

        final states = <BooksListState>[];
        controller.stream.listen(states.add);

        await controller.getNewBooks(isRefreshing: true);

        expect(states.any((s) => s is Loading), isFalse);
        expect(states.last, isA<Loaded>());
      },
    );
  });
}
