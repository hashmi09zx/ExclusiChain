import 'package:exclusi_chain/screens/transfer_owner/transfer_otp.dart';
import 'package:exclusi_chain/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class TransferOwnershipScreen extends StatefulWidget {
  const TransferOwnershipScreen({super.key});

  @override
  State<TransferOwnershipScreen> createState() =>
      _TransferOwnershipScreenState();
}

class _TransferOwnershipScreenState extends State<TransferOwnershipScreen> {
  final TextEditingController productIdController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();

  bool isLoading = false;

  Future<void> transferOwnership() async {
  setState(() => isLoading = true);

  try {
    String? token = await LogInApiService().getToken();

    if (token == null) {
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Authentication required. Please log in.")),
      );
      return;
    }

    final url = Uri.parse(
        "http://65.0.204.254:4000/api/product/transfer-ownership/${productIdController.text.trim()}");

    final response = await http.put(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token"
      },
    );

    setState(() => isLoading = false);

    print("Response Status Code: ${response.statusCode}");
    print("Bearer Token: $token");

    if (response.statusCode == 200 || response.statusCode == 201) {
      final data = jsonDecode(response.body);
      String productId = data["product_id"];
      String requestedUserId = data["requested_user_id"];

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => TransferOtpScreen(
            productId: productId,
            requestedUserId: requestedUserId,
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            response.statusCode == 403
                ? "Unauthorized request. Please log in again."
                : "Transfer failed. Please try again.",
          ),
        ),
      );
    }
  } catch (e) {
    setState(() => isLoading = false);
    print("Error: $e");
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("An error occurred. Check your network.")),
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
                          "Transfer Ownership",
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
                        _buildInputField(
                            Icons.tag, "Product ID", productIdController),
                        const SizedBox(height: 12),
                        _buildInputField(
                            Icons.email, "Email Address", emailController),
                        const SizedBox(height: 12),
                        _buildInputField(
                            Icons.phone, "Mobile Number", mobileController),
                        const Spacer(),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: isLoading ? null : transferOwnership,
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  const Color.fromRGBO(119, 255, 0, 1),
                              padding: const EdgeInsets.symmetric(vertical: 15),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: isLoading
                                ? const CircularProgressIndicator(
                                    color: Colors.black)
                                : const Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "Send OTP to Seller",
                                        style: TextStyle(
                                          fontFamily: 'DM Sans',
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black,
                                        ),
                                      ),
                                      SizedBox(width: 8),
                                      Icon(Icons.send_rounded,
                                          color: Colors.black),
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

  Widget _buildInputField(
      IconData icon, String hint, TextEditingController controller) {
    return TextField(
      controller: controller,
      style: const TextStyle(color: Colors.white, fontFamily: 'DM Sans'),
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.grey[900],
        prefixIcon: Icon(icon, color: Colors.white70),
        hintText: hint,
        hintStyle:
            const TextStyle(color: Colors.white54, fontFamily: 'DM Sans'),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
