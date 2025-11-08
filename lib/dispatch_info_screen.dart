import 'package:flutter/material.dart';

class DispatchInfoScreen extends StatelessWidget {
  const DispatchInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Top bar with back arrow and title
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {},
        ),
        title: const Text(
          'Dispatch Info',
          style: TextStyle(
            fontStyle: FontStyle.italic,
            fontWeight: FontWeight.w400,
            color: Colors.black87,
          ),
        ),
        backgroundColor: Colors.grey[400],
        elevation: 0,
        centerTitle: true,
      ),

      // Main page body
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(40.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Sender's Info Section
            const Text(
              "Sender's Info.",
              style: TextStyle(
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.w400,
                fontSize: 20,
              ),
            ),
            const SizedBox(height: 10),

            // Pick up address
            const Text("Pick Up Address",
             style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 15,
              ),
              ),
            const SizedBox(height: 5),
             TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(13),
                ),
              ),
            ),
            const SizedBox(height: 15),

            // Sender name
            const Text("Sender's name",
             style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 15,
              ),
              ),
            const SizedBox(height: 5),
             TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(13),
                ),
              ),
            ),
            const SizedBox(height: 15),

            // Sender phone
            const Text("Sender's phone number",
              style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                ),
            ),
            const SizedBox(height: 5),
             TextField(
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(13),
                ),
              ),
            ),
            const SizedBox(height: 25),

            // Receiver's Info Section
            const Text(
              "Receiver's Info.",
              style: TextStyle(
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.w400,
                fontSize: 20,
              ),
            ),
            const SizedBox(height: 10),

            // Delivery Address
            const Text("Delivery Address",
              style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                ),
            ),
            const SizedBox(height: 5),
             TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(13),
                ),
              ),
            ),
            const SizedBox(height: 15),

            // Receiver name
            const Text("Receiver's name",
              style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                ),
            ),
            const SizedBox(height: 5),
             TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(13),
                ),
              ),
            ),
            const SizedBox(height: 15),

            // Receiver phone
            const Text("Receiver's phone number",
              style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                ),
            ),
            const SizedBox(height: 5),
             TextField(
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(13),
                ),
              ),
            ),
            const SizedBox(height: 25),

            // Secret Code
            const Text(
              "Secret Code",
              style: TextStyle(fontStyle: FontStyle.italic, fontSize: 20),
            ),
            const SizedBox(height: 5),
             TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(13),
                ),
              ),
            ),
            const SizedBox(height: 30),

            // Done Button
            Center(
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent[700]
,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(13),
                    ),
                  ),
                  child: const Text(
                    "Done",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
