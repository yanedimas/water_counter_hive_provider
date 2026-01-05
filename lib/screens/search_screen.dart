import 'package:contact_bloc_go_router/bloc/contact_bloc.dart';
import 'package:contact_bloc_go_router/bloc/contact_event.dart';
import 'package:contact_bloc_go_router/bloc/contact_state.dart';
import 'package:contact_bloc_go_router/widgets/contact_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final searchController = TextEditingController();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Поиск'),
      ),
      body: Column(
        children: [
          // Поле поиска
          Padding(
            padding: EdgeInsets.all(16),
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Введите имя',
                border: OutlineInputBorder(),
              ),
              onChanged: (query) {
                // При каждом изменении текста — отправляем событие поиска
                context.read<ContactBloc>().add(SearchContactEvent(query));
              },
            ),
          ),

          // Результаты поиска
          Expanded(
            child: BlocBuilder<ContactBloc, ContactState>(
              builder: (context, state) {
                // Если поле пустое — показываем подсказку
                if (state.query.isEmpty) {
                  return Center(
                    child: Text('Введите имя для поиска'),
                  );
                }

                // Если ничего не найдено
                if (state.searchResult.isEmpty) {
                  return Center(
                    child: Text('Ничего не найдено'),
                  );
                }

                // Показываем результаты
                return ListView.builder(
                  itemCount: state.searchResult.length,
                  itemBuilder: (context, index) {
                    final contact = state.searchResult[index];
                    return GestureDetector(
                      onTap: () => context.go('/details/${contact.id}'),
                      child: ContactCard(contact: contact),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
