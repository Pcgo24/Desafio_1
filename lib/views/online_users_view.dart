import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// Removido import desnecessário
import '../viewmodels/online_users_state_notifier.dart';

final onlineUsersProvider =
    StateNotifierProvider<OnlineUsersStateNotifier, OnlineUsersState>((ref) {
      final users = [
        OnlineUser(id: '1', name: 'Alice'),
        OnlineUser(id: '2', name: 'Bob'),
        OnlineUser(id: '3', name: 'Carol'),
        OnlineUser(id: '4', name: 'David'),
      ];
      return OnlineUsersStateNotifier(users);
    });

class OnlineUsersView extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(onlineUsersProvider);
    final notifier = ref.read(onlineUsersProvider.notifier);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(
            decoration: InputDecoration(
              labelText: 'Buscar usuário',
              border: OutlineInputBorder(),
            ),
            onChanged: notifier.setSearchTerm,
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: state.filteredUsers.length,
            itemBuilder: (context, index) {
              final user = state.filteredUsers[index];
              return ListTile(
                title: Text(user.name),
                leading: Icon(Icons.person),
              );
            },
          ),
        ),
      ],
    );
  }
}
