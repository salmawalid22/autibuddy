import 'package:flutter/material.dart';
import 'fv_page4.dart';

class FVPage3 extends StatelessWidget {
  const FVPage3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green[100],
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),

              const Center(
                child: Text(
                  "Vegetables & fruits 💙", // ✅ مسافة اتظبطت
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ),

              const SizedBox(height: 20),

              /// ✅ الصورة الكبيرة
              Center(
                child: Image.asset('assets/images/carrot.jpg', height: 140),
              ),

              const SizedBox(height: 25),

              buildItem("Grapes", 'assets/images/grapes.jpg', context),
              buildItem("Mango", 'assets/images/mango.jpg', context),
              buildItem("Carrot", 'assets/images/carrot.jpg', context),

              const Spacer(),

              Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 10,
                    ),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text("Back", style: TextStyle(fontSize: 18)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildItem(String text, String image, BuildContext context) {
    return InkWell(
      onTap: () {
        if (text == "Carrot") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const FVPage4()),
          );
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            /// ✅ صورة دايرة ثابتة
            CircleAvatar(radius: 30, backgroundImage: AssetImage(image)),

            const SizedBox(width: 20),

            Text(
              text,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}
