import 'package:flutter/material.dart'

void main() {
  runApp(const LoginSystemApp());
}

class LoginSystemApp extends StatelessWidget {
  const LoginSystemApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginSystem(),
    );
  }
}

class UserModel {
  final int id;
  final String name;
  final String email;
  final String password;

  UserModel({required this.id, required this.name, required this.email, required this.password});
}

class LoginSystem extends StatefulWidget {
  const LoginSystem({Key? key}) : super(key: key);

  @override
  _LoginSystemState createState() => _LoginSystemState();
}

class _LoginSystemState extends State<LoginSystem> {
  String currentView = 'login';
  bool showPassword = false;
  bool isLoggedIn = false;
  UserModel? currentUser;

  // Simulated users database
  List<UserModel> users = [
    UserModel(id: 1, name: "Demo User", email: "demo@example.com", password: "demo123"),
  ];

  // Form
  TextEditingController loginEmail = TextEditingController();
  TextEditingController loginPassword = TextEditingController();

  TextEditingController signupName = TextEditingController();
  TextEditingController signupEmail = TextEditingController();
  TextEditingController signupPassword = TextEditingController();
  TextEditingController signupConfirmPassword = TextEditingController();

  TextEditingController resetEmail = TextEditingController();

  // Message
  String messageText = "";
  bool messageSuccess = false;

  void showMessage(bool success, String msg) {
    setState(() {
      messageText = msg;
      messageSuccess = success;
    });

    Future.delayed(Duration(seconds: 4), () {
      setState(() {
        messageText = "";
      });
    });
  }

  // Login
  void handleLogin() {
    if (loginEmail.text.isEmpty || loginPassword.text.isEmpty) {
      showMessage(false, "Please fill in all fields");
      return;
    }

    final user = users.firstWhere(
      (u) => u.email == loginEmail.text && u.password == loginPassword.text,
      orElse: () => UserModel(id: -1, name: "", email: "", password: ""),
    );

    if (user.id != -1) {
      setState(() {
        isLoggedIn = true;
        currentUser = user;
      });
      showMessage(true, "Login successful!");
      loginEmail.clear();
      loginPassword.clear();
    } else {
      showMessage(false, "Invalid email or password");
    }
  }

  // Signup
  void handleSignup() {
    if (signupName.text.isEmpty ||
        signupEmail.text.isEmpty ||
        signupPassword.text.isEmpty ||
        signupConfirmPassword.text.isEmpty) {
      showMessage(false, "Please fill in all fields");
      return;
    }

    if (signupPassword.text.length < 6) {
      showMessage(false, "Password must be at least 6 characters");
      return;
    }

    if (signupPassword.text != signupConfirmPassword.text) {
      showMessage(false, "Passwords do not match");
      return;
    }

    if (users.any((u) => u.email == signupEmail.text)) {
      showMessage(false, "Email already registered");
      return;
    }

    final newUser = UserModel(
      id: users.length + 1,
      name: signupName.text,
      email: signupEmail.text,
      password: signupPassword.text,
    );

    setState(() {
      users.add(newUser);
      currentView = 'login';
    });

    showMessage(true, "Account created successfully!");
    signupName.clear();
    signupEmail.clear();
    signupPassword.clear();
    signupConfirmPassword.clear();
  }

  // Reset password
  void handlePasswordReset() {
    if (resetEmail.text.isEmpty) {
      showMessage(false, "Please enter your email");
      return;
    }

    if (users.any((u) => u.email == resetEmail.text)) {
      showMessage(true, "Password reset link sent!");
      resetEmail.clear();
      Future.delayed(Duration(seconds: 2), () {
        setState(() {
          currentView = 'login';
        });
      });
    } else {
      showMessage(false, "Email not found");
    }
  }

  // Logout
  void handleLogout() {
    setState(() {
      isLoggedIn = false;
      currentUser = null;
    });
    showMessage(true, "Logged out successfully");
  }

  // UI — Text Input Component
  Widget inputField(String label, IconData icon, TextEditingController controller,
      {bool isPassword = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontWeight: FontWeight.bold)),
        SizedBox(height: 6),
        TextField(
          controller: controller,
          obscureText: isPassword && !showPassword,
          decoration: InputDecoration(
            prefixIcon: Icon(icon),
            suffixIcon: isPassword
                ? IconButton(
                    icon: Icon(showPassword ? Icons.visibility_off : Icons.visibility),
                    onPressed: () {
                      setState(() {
                        showPassword = !showPassword;
                      });
                    },
                  )
                : null,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
        )
      ],
    );
  }

  // Dashboard After Login
  Widget dashboard() {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dashboard"),
        backgroundColor: Colors.indigo,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Welcome Back!", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
            SizedBox(height: 20),
            Text("Name: ${currentUser!.name}", style: TextStyle(fontSize: 18)),
            Text("Email: ${currentUser!.email}", style: TextStyle(fontSize: 18)),
            Text("User ID: #${currentUser!.id}", style: TextStyle(fontSize: 18)),
            SizedBox(height: 40),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              onPressed: handleLogout,
              child: Text("Logout"),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (isLoggedIn && currentUser != null) return dashboard();

    return Scaffold(
      backgroundColor: Colors.indigo.shade100,
      body: Center(
        child: Container(
          width: 380,
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                if (messageText.isNotEmpty)
                  Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: messageSuccess ? Colors.green.shade50 : Colors.red.shade50,
                      border: Border(left: BorderSide(color: messageSuccess ? Colors.green : Colors.red, width: 5)),
                    ),
                    child: Row(
                      children: [
                        Icon(messageSuccess ? Icons.check_circle : Icons.error, color: messageSuccess ? Colors.green : Colors.red),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(messageText,
                              style: TextStyle(
                                  color: messageSuccess ? Colors.green.shade800 : Colors.red.shade800,
                                  fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                  ),

                SizedBox(height: 20),

                Text(
                  currentView == 'login'
                      ? "Welcome Back"
                      : currentView == 'signup'
                          ? "Create Account"
                          : "Reset Password",
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),

                SizedBox(height: 20),

                // ---- LOGIN ----
                if (currentView == 'login') ...[
                  inputField("Email", Icons.email, loginEmail),
                  SizedBox(height: 12),
                  inputField("Password", Icons.lock, loginPassword, isPassword: true),
                  SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(onPressed: () {}, child: Text("Remember me")),
                      TextButton(
                        onPressed: () => setState(() => currentView = "reset"),
                        child: Text("Forgot Password?"),
                      )
                    ],
                  ),
                  ElevatedButton(
                    onPressed: handleLogin,
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.indigo, minimumSize: Size(double.infinity, 45)),
                    child: Text("Login"),
                  ),
                  SizedBox(height: 8),
                  Text("Demo: demo@example.com / demo123"),
                ],

                // ---- SIGNUP ----
                if (currentView == 'signup') ...[
                  inputField("Full Name", Icons.person, signupName),
                  SizedBox(height: 12),
                  inputField("Email", Icons.email, signupEmail),
                  SizedBox(height: 12),
                  inputField("Password", Icons.lock, signupPassword, isPassword: true),
                  SizedBox(height: 12),
                  inputField("Confirm Password", Icons.lock_outline, signupConfirmPassword, isPassword: true),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: handleSignup,
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.indigo, minimumSize: Size(double.infinity, 45)),
                    child: Text("Sign Up"),
                  ),
                ],

                // ---- RESET ----
                if (currentView == 'reset') ...[
                  inputField("Email", Icons.email, resetEmail),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: handlePasswordReset,
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.indigo, minimumSize: Size(double.infinity, 45)),
                    child: Text("Send Reset Link"),
                  ),
                  TextButton(
                      onPressed: () => setState(() => currentView = "login"),
                      child: Text("Back to Login"))
                ],

                SizedBox(height: 20),

                // Navigation Tabs (login/signup)
                if (currentView != 'reset')
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextButton(
                          onPressed: () => setState(() => currentView = 'login'),
                          child: Text("Login")),
                      Text("|"),
                      TextButton(
                          onPressed: () => setState(() => currentView = 'signup'),
                          child: Text("Sign Up")),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
