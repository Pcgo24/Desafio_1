import 'package:flutter_riverpod/flutter_riverpod.dart';

class OnlineUser {
  final String id;
  final String name;
  OnlineUser({required this.id, required this.name});
}

class OnlineUsersState {
  final List<OnlineUser> users;
  final String searchTerm;

  OnlineUsersState({required this.users, this.searchTerm = ''});

  List<OnlineUser> get filteredUsers {
    if (searchTerm.isEmpty) return users;
    return users
        .where(
          (user) => user.name.toLowerCase().contains(searchTerm.toLowerCase()),
        )
        .toList();
  }

  OnlineUsersState copyWith({List<OnlineUser>? users, String? searchTerm}) {
    return OnlineUsersState(
      users: users ?? this.users,
      searchTerm: searchTerm ?? this.searchTerm,
    );
  }
}

class OnlineUsersStateNotifier extends StateNotifier<OnlineUsersState> {
  OnlineUsersStateNotifier(List<OnlineUser> initialUsers)
    : super(OnlineUsersState(users: initialUsers));

  void setSearchTerm(String term) {
    state = state.copyWith(searchTerm: term);
  }
}
