import 'package:flutter/material.dart';
import 'package:test1/profile_screen/widgets/app_back_button.dart';
import 'package:test1/profile_screen/widgets/app_dropdown.dart';
import 'package:test1/profile_screen/widgets/app_textform_field.dart';
import 'package:test1/profile_screen/widgets/category_title.dart';
import 'package:test1/profile_screen/widgets/field_title.dart';
import 'package:test1/profile_screen/widgets/service_input.dart';
import 'package:test1/profile_screen/widgets/upload_box.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String profileValue = 'Company';
  String designation = "Company";

  final List<String> profileTypes = ["Company", "Individual", "Organization"];

  final List<String> designations = ["Company", "Manager", "Developer", "Designer"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        title: Text('Profile'),
        centerTitle: true,
        leading: AppBackButton(),
        backgroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          spacing: 8,
          crossAxisAlignment: .start,
          children: [
            FieldTitle(title: 'Profile Type'),
            AppDropDown(
              value: profileValue,
              itemList: profileTypes,
              onChanged: (newValue) {
                setState(() {
                  profileValue = newValue!;
                });
              },
            ),
            CategoryTitle(title: 'Cover Photo'),
            UploadBox(
              height: 140,
              child: Column(
                mainAxisAlignment: .center,
                children: const [
                  Icon(Icons.cloud_upload_outlined, size: 40),
                  SizedBox(height: 10),
                  Text("Upload jpg, png (max 5MB)", style: TextStyle(fontSize: 14)),
                ],
              ),
            ),
            CategoryTitle(title: 'Profile Photo'),
            UploadBox(
              height: 120,
              child: Row(
                mainAxisAlignment: .spaceAround,
                children: [
                  Container(
                    height: 70,
                    width: 70,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.person_outline, size: 35),
                  ),
                  const SizedBox(width: 20),
                  Column(
                    mainAxisAlignment: .center,
                    children: const [
                      Icon(Icons.cloud_upload_outlined, size: 32),
                      SizedBox(height: 8),
                      Text("Upload jpg, png (max 5MB)"),
                    ],
                  ),
                ],
              ),
            ),
            CategoryTitle(title: 'Bio'),
            AppTextformField(title: 'Name', hint: 'John'),
            FieldTitle(title: 'Role/Designation'),
            AppDropDown(
              value: designation,
              itemList: designations,
              onChanged: (newValue) {
                setState(() {
                  designation = newValue!;
                });
              },
            ),
            AppTextformField(title: 'About', maxLine: 3),
            AppTextformField(title: 'Location'),
            CategoryTitle(title: 'Professional Details'),
            AppTextformField(title: 'Years of Experience'),
            AppTextformField(title: 'Industry'),
            AppTextformField(title: 'Founded'),
            AppTextformField(title: 'Project Experience'),
            ServiceInput(),
            CategoryTitle(title: 'Social'),
            AppTextformField(title: 'Instagram'),
            AppTextformField(title: 'LinkedIn'),
            AppTextformField(title: 'Twitter'),
            CategoryTitle(title: 'Gallery'),
            UploadBox(
              height: 130,
              width: 100,
              child: Column(
                mainAxisAlignment: .center,
                children: const [
                  Icon(Icons.cloud_upload_outlined, size: 32),
                  SizedBox(height: 8),
                  Text("Upload"),
                ],
              ),
            ),
            CategoryTitle(title: 'Testimonials', hasTrailing: true),
            AppTextformField(title: 'Name'),
            AppTextformField(title: 'Designation'),
            AppTextformField(title: 'Testimonial', maxLine: 3),
            CategoryTitle(title: 'Profile Picture'),
            UploadBox(
              height: 130,
              width: 100,
              child: Column(
                mainAxisAlignment: .center,
                children: const [
                  Icon(Icons.cloud_upload_outlined, size: 32),
                  SizedBox(height: 8),
                  Text("Upload"),
                ],
              ),
            ),
            CategoryTitle(title: 'Certifications', hasTrailing: true),
            Row(
              spacing: 8,
              children: [
                Expanded(child: AppTextformField()),
                Container(
                  padding: EdgeInsets.all(8),
                  height: 48,
                  decoration: BoxDecoration(
                    border: Border.all(color: const Color(0xFF67B4EE)),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Text("Upload pdf"),
                      SizedBox(width: 8),
                      Icon(Icons.cloud_upload_outlined, size: 32),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: EdgeInsets.all(18),
                  backgroundColor: Color(0xFF1B2F62),
                  foregroundColor: Colors.white,
                ),
                child: Text(
                  "Continue",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
