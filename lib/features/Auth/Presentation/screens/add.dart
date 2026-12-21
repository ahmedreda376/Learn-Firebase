import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/Auth/Presentation/screens/home_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_application_1/features/Auth/Presentation/widgets/custom_textformField.dart';
import 'package:flutter_application_1/features/Auth/Presentation/widgets/custombuttonauth.dart';

class AddCategory extends StatefulWidget {
  const AddCategory({super.key});

  @override
  State<AddCategory> createState() => _AddCategoryState();
}

class _AddCategoryState extends State<AddCategory> {
  GlobalKey<FormState> formState = GlobalKey<FormState>();

  TextEditingController name = TextEditingController();

  CollectionReference users = FirebaseFirestore.instance.collection("users");

  updateName() async {
    if (formState.currentState!.validate()) {
      try {
        await users.doc(FirebaseAuth.instance.currentUser!.uid).set({
          "full_name": name.text,
        });
        print("Name Updated Successfully");
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => Homepage()),
        );

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Name Updated Successfully")),
        );
      } catch (e) {
        print("Error $e");
      }
    }
  }

  @override
  void dispose() {
    name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Update Name")),
      body: Form(
        key: formState,
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 25),
              child: CustomTextForm(
                hinttext: "Enter Full Name",
                mycontroller: name,
                validator: (val) {
                  if (val == null || val.trim().isEmpty) {
                    return "Can't Be Empty";
                  }
                  return null;
                },
              ),
            ),
            CustomButtonAuth(
              title: "Update",
              onPressed: () {
                updateName();
              },
            ),
          ],
        ),
      ),
    );
  }
}
