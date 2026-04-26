import 'package:flutter/material.dart';
import 'fv_page8.dart';

class FVPage7 extends StatelessWidget {
  const FVPage7({super.key});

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
                  "Vegetables & fruits 💙",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ),

              const SizedBox(height: 20),

              /// ✅ الصورة الكبيرة
              Center(
                child: Image.asset('assets/images/orange.jpg', height: 140),
              ),

              const SizedBox(height: 25),

              buildItem("Apple", 'assets/images/apple.jpg', context),
              buildItem("Tomato", 'assets/images/tomato.jpg', context),
              buildItem("Orange", 'assets/images/orange.jpg', context),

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
        if (text == "Orange") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const FVPage8()),
          );
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            /// ✅ صورة دايرة بحجم ثابت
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
