import 'package:flutter/material.dart';

class CreateAccountPage extends StatefulWidget {
  const CreateAccountPage({super.key});

  @override
  State<CreateAccountPage> createState() => _CreateAccountPageState();
}

class _CreateAccountPageState extends State<CreateAccountPage> {
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final addressController = TextEditingController();
  final dobController = TextEditingController();
  final mobileController = TextEditingController();
  final locationController = TextEditingController();
  final dojController = TextEditingController();
  final passwordController = TextEditingController();

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void saveAccount() {
    if (firstNameController.text.trim().isEmpty) {
      showMessage("Enter First Name");
    } else if (lastNameController.text.trim().isEmpty) {
      showMessage("Enter Last Name");
    } else if (emailController.text.trim().isEmpty) {
      showMessage("Enter Email");
    } else if (!RegExp(
      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
    ).hasMatch(emailController.text.trim())) {
      showMessage("Enter Valid Email");
    } else if (addressController.text.trim().isEmpty) {
      showMessage("Enter Address");
    } else if (dobController.text.trim().isEmpty) {
      showMessage("Enter DOB");
    } else if (mobileController.text.trim().isEmpty) {
      showMessage("Enter Mobile Number");
    } else if (mobileController.text.trim().length != 10) {
      showMessage("Mobile Number must be 10 digits");
    } else if (locationController.text.trim().isEmpty) {
      showMessage("Enter Location");
    } else if (dojController.text.trim().isEmpty) {
      showMessage("Enter Date Of Joining");
    } else if (passwordController.text.trim().isEmpty) {
      showMessage("Enter Password");
    } else if (passwordController.text.trim().length < 6) {
      showMessage("Password must be at least 6 characters");
    } else {
      showMessage("Account Created Successfully");

      // Navigate to Login Page if needed
      // Navigator.pushReplacement(
      //   context,
      //   MaterialPageRoute(
      //     builder: (context) => const LoginPage(),
      //   ),
      // );
    }
  }

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    addressController.dispose();
    dobController.dispose();
    mobileController.dispose();
    locationController.dispose();
    dojController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              /// Header
              Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.arrow_back_ios),
                  ),
                  const SizedBox(width: 5),
                  const Text(
                    "Create Account",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  const CircleAvatar(
                    radius: 22,
                    backgroundColor: Color(0xff0A6A5C),
                    child: Icon(
                      Icons.person,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              /// Form Card
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.grey.shade300),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade200,
                      blurRadius: 6,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    buildField(
                      title: "First Name",
                      hint: "Enter First Name",
                      controller: firstNameController,
                    ),

                    buildField(
                      title: "Last Name",
                      hint: "Enter Last Name",
                      controller: lastNameController,
                    ),

                    buildField(
                      title: "Email",
                      hint: "Enter Email",
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                    ),

                    buildField(
                      title: "Address",
                      hint: "Enter Address",
                      controller: addressController,
                      maxLines: 3,
                    ),

                    buildField(
                      title: "DOB",
                      hint: "Enter DOB",
                      controller: dobController,
                    ),

                    buildField(
                      title: "Mobile Number",
                      hint: "Enter Number",
                      controller: mobileController,
                      keyboardType: TextInputType.phone,
                    ),

                    buildField(
                      title: "Location",
                      hint: "Enter Location",
                      controller: locationController,
                    ),

                    buildField(
                      title: "DOJ",
                      hint: "Enter Date Of Joining",
                      controller: dojController,
                    ),

                    buildField(
                      title: "Password",
                      hint: "Enter Password",
                      controller: passwordController,
                      obscureText: true,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              /// Save Button
              SizedBox(
                width: double.infinity,
                height: 55,
                child: InkWell(
                  onTap: saveAccount,
                  borderRadius: BorderRadius.circular(30),
                  child: Ink(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      gradient: const LinearGradient(
                        colors: [
                          Colors.black,
                          Color(0xff008B72),
                        ],
                      ),
                    ),
                    child: const Center(
                      child: Text(
                        "Save",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildField({
    required String title,
    required String hint,
    required TextEditingController controller,
    bool obscureText = false,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 8),

        TextFormField(
          controller: controller,
          obscureText: obscureText,
          maxLines: maxLines,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hint,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 15,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),

        const SizedBox(height: 18),
      ],
    );
  }
}