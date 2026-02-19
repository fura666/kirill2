import 'package:flutter/material.dart';
import 'registration_screen.dart';
import '../widgets/profile_info.dart';
import '../models/profile.dart';

class HomeScreen extends StatelessWidget {
  final Profile profile;

  const HomeScreen({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text("@${profile.firstName}"),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: TextButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const RegistrationScreen(),
                  ),
                );
              },
              style: TextButton.styleFrom(
                foregroundColor: Colors.grey[800],
                textStyle: const TextStyle(fontSize: 18),
              ),
              child: const Text("Выйти"),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ProfileSection(
          children: [
            ProfileInfoText(
              placeholder: 'E-mail',
              text: profile.email,
              isAccent: true,
            ),
            ProfileInfoText(
              placeholder: 'Имя',
              text: profile.firstName,
              isAccent: true,
            ),
            ProfileInfoText(
              placeholder: 'Фамилия',
              text: profile.lastName.isEmpty ? '-' : profile.lastName,
              isAccent: true,
            ),
            ProfileInfoText(
              placeholder: 'Номер телефона',
              text: profile.phoneNumber.isEmpty ? '-' : profile.phoneNumber,
            ),
            ProfileInfoText(
              placeholder: 'Био',
              text: profile.bio.isEmpty ? '-' : profile.bio,
            ),
            ProfileInfoText(
              placeholder: 'Зарегистрирован',
              text: '${profile.registeredAt.day}.${profile.registeredAt.month}.${profile.registeredAt.year}',
              showDivider: false,
            ),
          ],
        ),
      ),
    );
  }
}

class ProfileSection extends StatelessWidget {
  final List<Widget> children;

  const ProfileSection({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: Card.filled(
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: children,
              ),
            ),
          ),
        ),
      ],
    );
  }
}