import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;

class VerifyOwnershipScreen extends StatefulWidget {
  const VerifyOwnershipScreen({super.key});

  @override
  State<VerifyOwnershipScreen> createState() => _VerifyOwnershipScreenState();
}

class _VerifyOwnershipScreenState extends State<VerifyOwnershipScreen> {
  final TextEditingController productIdController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();

  bool isLoading = false;

  Future<void> verifyOwnership() async {
  setState(() => isLoading = true);

  final url = Uri.parse("http://65.0.204.254:4000/api/product/authenticate-product"); // Replace with actual API
  final response = await http.post(
    url,
    headers: {"Content-Type": "application/json"},
    body: jsonEncode({
      "product_id": productIdController.text.trim(),
    }),
  );
  print(response.body);

  setState(() => isLoading = false);

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);

    String registeredPhone = data["phone"];
    String enteredPhone = mobileController.text.trim();

    bool isVerified = registeredPhone == enteredPhone;

    // Show result
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isVerified ? "Ownership Verified" : "Verification Failed"),
        content: Text(isVerified
            ? "This product is verified as authentic!"
            : "The provided phone number does not match our records."),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("OK"))
        ],
      ),
    );
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Failed to verify. Please try again.")),
    );
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.black,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const SizedBox(height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/image 5.png',
                              width: 40,
                              height: 40,
                              fit: BoxFit.fill,
                            ),
                            SizedBox(width: 4),
                            RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: "EXCLUSI",
                                    style: GoogleFonts.notoSans(
                                      fontSize: 18,
                                      color: Colors.white,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  TextSpan(
                                    text: "CHAIN",
                                    style: GoogleFonts.notoSans(
                                      fontSize: 18,
                                      color: Color.fromRGBO(119, 255, 0, 1),
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ), // Replace with actual logo
                        Spacer(),
                        const Text(
                          "Verify Ownership",
                          style: TextStyle(
                            fontFamily: 'Rubik One',
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Color.fromRGBO(119, 255, 0, 1),
                          ),
                        ),
                        const SizedBox(height: 5),
                        const Text(
                          "Verify your product ownership so that \nit can stand out !!",
                          style: TextStyle(
                            fontFamily: 'DM Sans',
                            fontSize: 14,
                            color: Colors.white,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 20),
                        _buildInputField(Icons.tag, "Product ID", productIdController),
                        const SizedBox(height: 12),
                        _buildInputField(Icons.email, "Email Address", emailController),
                        const SizedBox(height: 12),
                        _buildInputField(Icons.phone, "Mobile Number", mobileController),
                        const Spacer(),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: isLoading ? null : verifyOwnership,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color.fromRGBO(119, 255, 0, 1),
                              padding: const EdgeInsets.symmetric(vertical: 15),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: isLoading
                                ? const CircularProgressIndicator(color: Colors.black)
                                : const Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "Verify Now",
                                        style: TextStyle(
                                          fontFamily: 'DM Sans',
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black,
                                        ),
                                      ),
                                      SizedBox(width: 8),
                                      Icon(Icons.verified, color: Colors.black),
                                    ],
                                  ),
                          ),
                        ),
                        const SizedBox(height: 15),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              "Want to buy any product? ",
                              style: TextStyle(
                                fontFamily: 'DM Sans',
                                fontSize: 14,
                                color: Colors.white,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {},
                              child: const Text(
                                "Go to Marketplace",
                                style: TextStyle(
                                  fontFamily: 'DM Sans',
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Color.fromRGBO(119, 255, 0, 1),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildInputField(IconData icon, String hint, TextEditingController controller) {
    return TextField(
      controller: controller,
      style: const TextStyle(color: Colors.white, fontFamily: 'DM Sans'),
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.grey[900],
        prefixIcon: Icon(icon, color: Colors.white70),
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white54, fontFamily: 'DM Sans'),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
