import 'package:flutter/material.dart';

class Recipepage extends StatefulWidget {
  const Recipepage({super.key});

  @override
  State<Recipepage> createState() => _RecipepageState();
}

class _RecipepageState extends State<Recipepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(),
        title: const Text("Perfect Chocolate Lava Cake"),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Image.asset(
                  "assets/cake.jpeg", // Remplace par ton image réelle
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                const Icon(
                  Icons.play_circle_fill,
                  size: 64,
                  color: Colors.white,
                ),
                const Positioned(
                  bottom: 10,
                  child: DecoratedBox(
                    decoration: BoxDecoration(color: Colors.black54),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      child: Text(
                        'Purchase to unlock video tutorial',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Expanded(
                        child: Text(
                          'Perfect Chocolate Lava Cake',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Text(
                        '\$7.99',
                        style: TextStyle(color: Colors.red, fontSize: 18),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Master the art of making molten chocolate dessert at home',
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      IconWithText(icon: Icons.timer, text: '30 min'),
                      IconWithText(icon: Icons.leaderboard, text: 'Easy'),
                      Row(
                        children: [
                          Icon(Icons.star, color: Colors.amber, size: 18),
                          SizedBox(width: 4),
                          Text('4.9 (189 reviews)'),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'By Burger Haven',
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Ingredients',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  ...['Chocolate', 'Butter', 'Eggs'].map(
                    (item) => ListTile(
                      leading: const Icon(
                        Icons.circle,
                        size: 10,
                        color: Colors.red,
                      ),
                      title: Text(item),
                    ),
                  ),
                  const Text(
                    '+ 2 more ingredients (unlock to view all)',
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Instructions',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const ListTile(
                    leading: CircleAvatar(
                      child: Text('1'),
                      backgroundColor: Colors.brown,
                    ),
                    title: Text('Melt chocolate'),
                  ),
                  const ListTile(
                    leading: CircleAvatar(
                      child: Text('2'),
                      backgroundColor: Colors.brown,
                    ),
                    title: Text('Mix ingredients'),
                  ),
                  const Text(
                    '+ 2 more steps (unlock to view all)',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class IconWithText extends StatelessWidget {
  final IconData icon;
  final String text;

  const IconWithText({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [Icon(icon, size: 18), const SizedBox(width: 4), Text(text)],
    );
  }
}
