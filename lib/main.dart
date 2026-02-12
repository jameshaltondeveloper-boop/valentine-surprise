import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Valentine's Day Surprise",
      theme: ThemeData(
        primarySwatch: Colors.pink,
        fontFamily: 'Poppins', // You can change this to any font you prefer
      ),
      home: SplashScreen(),
    );
  }
}

// --- SplashScreen ---
class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 3),
      vsync: this,
    );
    _animation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _controller.forward();
    Future.delayed(Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomeScreen()),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FadeTransition(
        opacity: _animation,
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Background Image (Couple Photo)
            Image.network(
              'https://plus.unsplash.com/premium_photo-1761409974186-c6e6bbe9cdc8?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MjAzfHx2YWxlbnRpbmVzJTIwZGF5JTIwY291cGxlcyUyMGxvdmV8ZW58MHx8MHx8fDA%3D',
              fit: BoxFit.cover,
            ),
            // Overlay to make text readable
            Container(color: Colors.black.withOpacity(0.5)),
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Happy Valentine's Day! \n Dear Ghania",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    'My Princes',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 48,
                      color: Colors.pink,
                    ),
                  ),
                  SizedBox(height: 20),
                  CircularProgressIndicator(color: Colors.pink),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- HomeScreen ---
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            "Valentine's Day Surprise",
            style: TextStyle(
              fontSize: 28,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        backgroundColor: Colors.pink,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Romantic Images Gallery with couple photos as background
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 4,
                  mainAxisSpacing: 4,
                ),
                itemCount: 6,
                itemBuilder: (context, index) {
                  return Stack(
                    children: [
                      // Background Image (Couple Photo)
                      Image.network(
                        'https://images.unsplash.com/photo-1770389356265-d1eeeda3430e?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTQ2fHx2YWxlbnRpbmVzJTIwZGF5JTIwY291cGxlcyUyMGxvdmUlMjBmb3IlMjBhcHAlMjBiYWNrZ3JvdW5kfGVufDB8fDB8fHww',
                        fit: BoxFit.cover,
                        height: 180,
                        width: 180,
                      ),
                      // Overlay to darken the image slightly
                      Container(color: Colors.black.withOpacity(0.4)),
                    ],
                  );
                },
              ),
            ),
            SizedBox(height: 5),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ProposalScreen()),
                );
              },
              style:
                  ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: 25.0,
                      vertical: 15.0,
                    ),
                  ).copyWith(
                    backgroundColor: MaterialStateProperty.all(Colors.pink),
                  ),
              child: Text(
                "Will You Marry Me?",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            SizedBox(height: 15),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SurpriseScreen()),
                );
              },
              style:
                  ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: 25.0,
                      vertical: 15.0,
                    ),
                  ).copyWith(
                    backgroundColor: MaterialStateProperty.all(Colors.pink),
                  ),
              child: Text(
                "Click for Surprise",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- ProposalScreen ---
class ProposalScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink,
        title: Text(
          "Special Proposal",
          style: TextStyle(
            fontSize: 28,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background Image (Couple Photo)
          Image.network(
            'https://images.unsplash.com/photo-1755091779712-fba534d3f46f?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTIxfHxwcm9wb3NhbCUyMG9uJTIwdmFsZW50aW5lcyUyMGRheXxlbnwwfHwwfHx8MA%3D%3D',
            fit: BoxFit.cover,
          ),
          // Overlay to make text readable
          Container(color: Colors.black.withOpacity(0.5)),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Will you marry me?",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: Text("Yay! We Did It! 💍💖"),
                            content: Text(
                              "You just made me the happiest person in the world! I can’t wait to start this beautiful journey with you.I’m so happy to spend my forever with you. You’ve made my dreams come true, and now we’ll make them even more beautiful together.",
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: Text("OKAY 💑"),
                              ),
                            ],
                          ),
                        );
                      },
                      child: Text(
                        "Yes",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.purple[800],
                        ),
                      ),
                    ),
                    SizedBox(width: 20),
                    ElevatedButton(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: Text("Oh No 💔"),
                            content: Text(
                              "I respect your feelings and I’ll be here whenever you’re ready. You’re my favorite person. Love doesn’t have a timeline, and I’m happy to share what we have.I’ll continue to love you.",
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: Text("OK 🌷"),
                              ),
                            ],
                          ),
                        );
                      },
                      child: Text(
                        "No",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.purple[800],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// --- SurpriseScreen ---
class SurpriseScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink,
        title: Text(
          "Surprise!",
          style: TextStyle(
            fontSize: 28,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background Image (Couple Photo)
          Image.network(
            'https://plus.unsplash.com/premium_photo-1670850874528-eee03c8eef7c?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NDF8fHZhbGVudGluZXMlMjBkYXklMjBnaWZ0JTIwYmFja2dyb3VuZHxlbnwwfHwwfHx8MA%3D%3D',
            fit: BoxFit.cover,
          ),
          // Overlay to make text readable
          Container(color: Colors.black.withOpacity(0.5)),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(
                  child: Text(
                    "I Love You Ghania!",
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                SizedBox(height: 130),
                Image.network(
                  'https://images.unsplash.com/photo-1644890587862-e309716adbca?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTZ8fHZhbGVudGluZXMlMjBkYXklMjBnaWZ0fGVufDB8fDB8fHww',
                  height: 300,
                  width: 300,
                  fit: BoxFit.cover,
                ),
                SizedBox(height: 70),
                Text(
                  "My spirtual Peace, \n My Princes, \n Everything...",
                  style: TextStyle(
                    fontSize: 28,
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
