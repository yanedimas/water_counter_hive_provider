import 'package:contact_bloc_go_router/bloc/contact_bloc.dart';
import 'package:contact_bloc_go_router/bloc/contact_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ContactDetailScreen extends StatelessWidget {
  final String contactId;

  const ContactDetailScreen({super.key, required this.contactId});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ContactBloc, ContactState>(builder: (context, state) {
      final contact = state.contacts.firstWhere((c) => c.id == contactId);
      return Scaffold(
        appBar: AppBar(
          title: Text(contact.name),
        ),
        body: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Иконка
              Center(
                child: Icon(Icons.person, size: 100, color: Colors.blue),
              ),
              SizedBox(height: 24),

              // Имя
              Text(
                contact.name,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 16),

              // Телефон
              Row(
                children: [
                  Icon(Icons.phone, color: Colors.grey),
                  SizedBox(width: 8),
                  Text(contact.phone, style: TextStyle(fontSize: 18)),
                ],
              ),
              SizedBox(height: 16),

              // Описание
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.info, color: Colors.grey),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(contact.description,
                        style: TextStyle(fontSize: 16)),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    });
  }
}
