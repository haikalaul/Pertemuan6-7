import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_application_1/model/profile_model.dart';

class ProfilePage extends StatefulWidget {
  final ProfileModel profile;

  const ProfilePage({super.key, required this.profile});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    final XFile? image =
        await _picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        widget.profile.imagePath = image.path;
      });
    }
  }

  ImageProvider _getAvatar() {
    if (widget.profile.imagePath != null &&
        widget.profile.imagePath!.isNotEmpty) {
      return FileImage(File(widget.profile.imagePath!));
    }
    return const NetworkImage(
        'https://i.pravatar.cc/300'); // default avatar
  }

  Widget _buildChip(String text) {
    return Chip(label: Text(text));
  }

  Widget _buildList(List<String> data) {
    if (data.isEmpty) {
      return const Text("Belum ada data");
    }
    return Column(
      children: data
          .map((e) => ListTile(
                leading: const Icon(Icons.check_circle_outline),
                title: Text(e),
              ))
          .toList(),
    );
  }

  Widget _section(String title, Widget child) {
    return Card(
      margin: const EdgeInsets.all(12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 10),
            child
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.profile;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // 🔥 HEADER MODERN
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 40),
                    GestureDetector(
                      onTap: _pickImage,
                      child: CircleAvatar(
                        radius: 50,
                        backgroundImage: _getAvatar(),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      p.nama.isEmpty ? "Nama belum diisi" : p.nama,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold),
                    ),
                    Text(
                      p.summary.isEmpty
                          ? "Summary belum diisi"
                          : p.summary,
                      style: const TextStyle(color: Colors.white70),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Column(
              children: [
                const SizedBox(height: 10),

                // 🔥 SKILLS
                _section(
                  "Skills",
                  Wrap(
                    spacing: 8,
                    children: p.skills.map(_buildChip).toList(),
                  ),
                ),

                // 🔥 EXPERIENCE
                _section("Experience", _buildList(p.experiences)),

                // 🔥 EDUCATION
                _section("Education", _buildList(p.education)),

                const SizedBox(height: 20),
              ],
            ),
          )
        ],
      ),
    );
  }
}