import 'package:contact_bloc_go_router/bloc/contact_bloc.dart';
import 'package:contact_bloc_go_router/bloc/contact_event.dart';
import 'package:contact_bloc_go_router/bloc/contact_state.dart';
import 'package:contact_bloc_go_router/widgets/contact_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ContactsScreen extends StatelessWidget {
  const ContactsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Контакты'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddDialog(context),
        child: Icon(Icons.add),
      ),
      body: BlocBuilder<ContactBloc, ContactState>(builder: (context, state) {
        if (state.contacts.isEmpty) {
          return Center(
            child: Text(
              'Список контактов пуст',
              style: TextStyle(fontSize: 25),
            ),
          );
        }
        return ListView.builder(
          itemBuilder: (context, index) {
            final contact = state.contacts[index];
            return GestureDetector(
              child: ContactCard(contact: contact),
              onTap: () => context.go('/details/${contact.id}'),
            );
          },
          itemCount: state.contacts.length,
        );
      }),
    );
  }

  void _showAddDialog(BuildContext context) {
    final nameController = TextEditingController();
    final phoneController = TextEditingController();
    final descriptionController = TextEditingController();
    showDialog(
        context: context,
        builder: (dialogContext) {
          return AlertDialog(
            title: Text('Новый контакт'),
            content: SizedBox(
              height: 200,
              width: 300,
              child: Column(
                children: [
                  TextField(
                    controller: nameController,
                    decoration: InputDecoration(hintText: 'Введите имя'),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  TextField(
                    controller: phoneController,
                    decoration: InputDecoration(hintText: 'Введите номер'),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  TextField(
                    controller: descriptionController,
                    decoration: InputDecoration(hintText: 'Введите описание'),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: Text('Отмена')),
              TextButton(
                  onPressed: () {
                    if (nameController.text.isNotEmpty &&
                        phoneController.text.isNotEmpty) {
                      context.read<ContactBloc>().add(AddContactEvent(
                          name: nameController.text,
                          phone: phoneController.text,
                          description: descriptionController.text));
                      Navigator.pop(dialogContext);
                    }
                  },
                  child: Text('Сохранить'))
            ],
          );
        });
  }
}
