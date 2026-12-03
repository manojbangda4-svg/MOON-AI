import 'package:flutter/material.dart';

void main() {
  runApp(const MoonAI());
}

class MoonAI extends StatelessWidget {
  const MoonAI({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MOON AI',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF090817),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF9575FF),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController controller = TextEditingController();

  final List<Map<String, String>> messages = [];

  void sendMessage() {
    final text = controller.text.trim();

    if (text.isEmpty) return;

    setState(() {
      messages.add({
        'role': 'user',
        'text': text,
      });

      messages.add({
        'role': 'ai',
        'text': 'Welcome to MOON AI! Your AI assistant is ready. '
            'Connect the AI backend to receive real AI responses.',
      });
    });

    controller.clear();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Widget featureCard(
    IconData icon,
    String title,
    String subtitle,
  ) {
    return Container(
      width: 145,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF17152B),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: const Color(0xFFB49AFF), size: 27),
          const SizedBox(height: 15),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            subtitle,
            style: const TextStyle(
              color: Colors.white54,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF090817),
        title: const Row(
          children: [
            Icon(Icons.nightlight_round,
                color: Color(0xFFB49AFF), size: 27),
            SizedBox(width: 10),
            Text(
              'MOON AI',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              setState(() => messages.clear());
            },
            icon: const Icon(Icons.add_comment_outlined),
            tooltip: 'New Chat',
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.account_circle_outlined),
          ),
        ],
      ),

      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: messages.isEmpty
                  ? SingleChildScrollView(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 35),

                          const Center(
                            child: Column(
                              children: [
                                Icon(
                                  Icons.nightlight_round,
                                  size: 75,
                                  color: Color(0xFFB49AFF),
                                ),
                                SizedBox(height: 18),
                                Text(
                                  'Hello, Welcome!',
                                  style: TextStyle(
                                    fontSize: 27,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 9),
                                Text(
                                  'Your World of Intelligence.',
                                  style: TextStyle(
                                    color: Colors.white54,
                                    fontSize: 15,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 45),

                          const Text(
                            'Explore MOON AI',
                            style: TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 18),

                          Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            children: [
                              featureCard(
                                Icons.auto_awesome,
                                'AI Chat',
                                'Ask anything',
                              ),
                              featureCard(
                                Icons.image_outlined,
                                'AI Images',
                                'Create pictures',
                              ),
                              featureCard(
                                Icons.picture_as_pdf,
                                'PDF Reader',
                                'Understand files',
                              ),
                              featureCard(
                                Icons.code,
                                'Coding',
                                'Write programs',
                              ),
                              featureCard(
                                Icons.language,
                                'Web Search',
                                'Explore information',
                              ),
                              featureCard(
                                Icons.mic_none,
                                'Voice AI',
                                'Talk with AI',
                              ),
                            ],
                          ),

                          const SizedBox(height: 30),

                          const Center(
                            child: Text(
                              'Powered by MOON AI',
                              style: TextStyle(
                                color: Colors.white30,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(18),
                      itemCount: messages.length,
                      itemBuilder: (context, index) {
                        final message = messages[index];
                        final isUser = message['role'] == 'user';

                        return Align(
                          alignment: isUser
                              ? Alignment.centerRight
                              : Alignment.centerLeft,
                          child: Container(
                            constraints: const BoxConstraints(
                              maxWidth: 300,
                            ),
                            margin: const EdgeInsets.only(bottom: 15),
                            padding: const EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              color: isUser
                                  ? const Color(0xFF6545B5)
                                  : const Color(0xFF201D38),
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Text(message['text']!),
                          ),
                        );
                      },
                    ),
            ),

            Container(
              padding: const EdgeInsets.all(14),
              decoration: const BoxDecoration(
                color: Color(0xFF111024),
                border: Border(
                  top: BorderSide(color: Colors.white12),
                ),
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.attach_file,
                      color: Color(0xFFB49AFF),
                    ),
                  ),

                  Expanded(
                    child: TextField(
                      controller: controller,
                      onSubmitted: (_) => sendMessage(),
                      decoration: InputDecoration(
                        hintText: 'Ask MOON anything...',
                        hintStyle: const TextStyle(
                          color: Colors.white38,
                        ),
                        filled: true,
                        fillColor: const Color(0xFF201D38),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding:
                            const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 13,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 8),

                  CircleAvatar(
                    backgroundColor: const Color(0xFF9575FF),
                    child: IconButton(
                      onPressed: sendMessage,
                      icon: const Icon(
                        Icons.arrow_upward,
                        color: Colors.white,
                      ),
                    ),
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
