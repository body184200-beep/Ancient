import 'dart:ui';
import 'package:flutter/material.dart';

class Details extends StatefulWidget {
  const Details({super.key});

  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fade;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeIn);

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget infoItem(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 28),
        const SizedBox(height: 5),
        Text(label,
            style: const TextStyle(color: Colors.white70, fontSize: 12))
      ],
    );
  }

  Widget featureCard(String title, String subtitle, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white24),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 28),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: const TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold)),
              Text(subtitle,
                  style: const TextStyle(color: Colors.white70, fontSize: 12))
            ],
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FadeTransition(
        opacity: _fade,
        child: Stack(
          children: [
            // 🔥 Gradient Background
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.black, Colors.redAccent],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),

            SafeArea(
              child: Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Column(
                  children: [
                    // 🔥 Top Bar
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          icon:
                          const Icon(Icons.arrow_back, color: Colors.white),
                          onPressed: () => Navigator.pop(context),
                        ),
                        const Text(
                          "Artifact Details",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(width: 40),
                      ],
                    ),

                    const SizedBox(height: 15),

                    // 🔥 Scrollable Glass Card
                    Expanded(
                      child: SingleChildScrollView(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(30),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                            child: Container(
                              padding: const EdgeInsets.all(25),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(30),
                                border: Border.all(color: Colors.white24),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  const CircleAvatar(
                                    radius: 60,
                                    backgroundImage: NetworkImage(
                                        "data:image/jpeg;base64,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"
                                            "xnnUIQ25jO0mVQW5kIayIoHIFyIQqJC2U5EIUQXIrUQgwmohCAH/9k="),
                                  ),
                                  const SizedBox(height: 20),
                                  const Text(
                                    "Ancient Artifact",
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 26,
                                        fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(height: 10),
                                  const Text(
                                    "Discovered in the heart of Egypt, this artifact represents the rich history and culture of ancient civilization.",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        color: Colors.white70, fontSize: 14),
                                  ),
                                  const SizedBox(height: 25),

                                  // 🔥 Info Row
                                  Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                    children: [
                                      infoItem(Icons.timer, "500 BC"),
                                      infoItem(Icons.location_on, "Giza"),
                                      infoItem(Icons.category, "Artifact"),
                                    ],
                                  ),

                                  const SizedBox(height: 25),

                                  // 🔥 Features
                                  featureCard("Material", "Gold & Stone",
                                      Icons.stars),
                                  featureCard("Condition", "Excellent",
                                      Icons.check_circle),
                                  featureCard("Discovery", "1922",
                                      Icons.history_edu),

                                  const SizedBox(height: 25),

                                  // 🔥 Action Buttons
                                  Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                    children: [
                                      ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.white,
                                          foregroundColor: Colors.red,
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 30, vertical: 15),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                            BorderRadius.circular(20),
                                          ),
                                        ),
                                        onPressed: () {},
                                        child: const Text("Follow"),
                                      ),
                                      ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.red,
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 30, vertical: 15),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                            BorderRadius.circular(20),
                                          ),
                                        ),
                                        onPressed: () {},
                                        child: const Text("Learn More"),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
