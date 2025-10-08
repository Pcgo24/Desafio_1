import 'package:flutter_test/flutter_test.dart';
import 'package:desafio1/viewmodels/online_users_state_notifier.dart';

void main() {
  group('OnlineUsersStateNotifier', () {
    final users = [
      OnlineUser(id: '1', name: 'Alice'),
      OnlineUser(id: '2', name: 'Bob'),
      OnlineUser(id: '3', name: 'Carol'),
      OnlineUser(id: '4', name: 'David'),
    ];
    late OnlineUsersStateNotifier notifier;

    setUp(() {
      notifier = OnlineUsersStateNotifier(users);
    });

    test('Retorna todos os usuários quando o termo de busca está vazio', () {
      expect(notifier.state.filteredUsers.length, users.length);
    });

    test('Filtra usuários corretamente pelo nome', () {
      notifier.setSearchTerm('a');
      final filtered = notifier.state.filteredUsers;
      expect(filtered.length, 2); // Alice e Carol
      expect(filtered.any((u) => u.name == 'Alice'), true);
      expect(filtered.any((u) => u.name == 'Carol'), true);
    });

    test('Busca é case insensitive', () {
      notifier.setSearchTerm('ALICE');
      final filtered = notifier.state.filteredUsers;
      expect(filtered.length, 1);
      expect(filtered.first.name, 'Alice');
    });

    test('Retorna lista vazia se nenhum usuário corresponde', () {
      notifier.setSearchTerm('Zoe');
      expect(notifier.state.filteredUsers.isEmpty, true);
    });
  });
}
