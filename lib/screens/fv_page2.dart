import 'package:flutter/material.dart';
import 'fv_page3.dart';

class FVPage2 extends StatelessWidget {
  const FVPage2({super.key});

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
                  "Vegetables & fruits 💙", // ✅ تصحيح
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ),

              const SizedBox(height: 20),

              /// ✅ الصورة الكبيرة
              Center(
                child: Image.asset('assets/images/apple.jpg', height: 140),
              ),

              const SizedBox(height: 25),

              buildItem("Strawberry", 'assets/images/strawberry.jpg', context),
              buildItem("Apple", 'assets/images/apple.jpg', context),
              buildItem("Cucumber", 'assets/images/cucumber.jpg', context),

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
        if (text == "Apple") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const FVPage3()),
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
