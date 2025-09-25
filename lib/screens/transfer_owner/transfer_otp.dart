import 'package:exclusi_chain/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class TransferOtpScreen extends StatefulWidget {
  final String productId;
  final String requestedUserId;

  const TransferOtpScreen({
    super.key,
    required this.productId,
    required this.requestedUserId,
  });

  @override
  State<TransferOtpScreen> createState() => _TransferOtpScreenState();
}

class _TransferOtpScreenState extends State<TransferOtpScreen> {
  List<TextEditingController> otpControllers =
      List.generate(6, (index) => TextEditingController());
  bool isLoading = false;

  Future<void> verifyOtp() async {
    setState(() => isLoading = true);

    final url = Uri.parse("http://65.0.204.254:4000/api/product/verify-otp");
    String? token = await LogInApiService().getToken();

    // Concatenating the OTP from the 6 input fields
    String otp = otpControllers.map((controller) => controller.text).join();

    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: jsonEncode({
        "otp": otp,
        "requested_user_id": widget.requestedUserId,
        "product_id": widget.productId,
      }),
    );

    setState(() => isLoading = false);
    print(response.statusCode);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      bool success = data["success"];

      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(success ? "Transfer Successful" : "Transfer Failed"),
          content: Text(success
              ? "Ownership transfer has been transfered to you successfully!"
              : "OTP verification failed. Please try again."),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text("OK"))
          ],
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("OTP verification failed. Please try again.")),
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
                            const SizedBox(width: 4),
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
                                      color: const Color.fromRGBO(119, 255, 0, 1),
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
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
                          "Secure Your Legacy – Instantly Transfer Ownership with Confidence!",
                          style: TextStyle(
                            fontFamily: 'DM Sans',
                            fontSize: 14,
                            color: Colors.white,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          "Enter OTP",
                          style: TextStyle(
                            fontFamily: 'DM Sans',
                            fontSize: 16,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 10),
                        _buildOtpField(),
                        const Spacer(),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: isLoading ? null : verifyOtp,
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
                                        "Transfer Now",
                                        style: TextStyle(
                                          fontFamily: 'DM Sans',
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black,
                                        ),
                                      ),
                                      SizedBox(width: 8),
                                      Icon(Icons.compare_arrows, color: Colors.black),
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

  Widget _buildOtpField() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(6, (index) {
        return SizedBox(
          width: 40,
          child: TextField(
            controller: otpControllers[index],
            style: const TextStyle(color: Colors.white, fontSize: 18),
            textAlign: TextAlign.center,
            keyboardType: TextInputType.number,
            maxLength: 1,
            decoration: InputDecoration(
              counterText: "",
              enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: Colors.white54),
                borderRadius: BorderRadius.circular(8),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: Color.fromRGBO(119, 255, 0, 1)),
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onChanged: (value) {
              if (value.isNotEmpty && index < 5) {
                FocusScope.of(context).nextFocus();
              }
            },
          ),
        );
      }),
    );
  }
}
