import 'dart:math';
import 'package:flutter/material.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  bool _showAnimal = false;
  double _mouseX = 0;
  double _mouseY = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MouseRegion(
        onHover: (event) {
          if (_showAnimal) {
            setState(() {
              _mouseX = event.localPosition.dx;
              _mouseY = event.localPosition.dy;
            });
          }
        },
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _showAnimal = !_showAnimal;
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 500),
                      width: 300,
                      height: 300,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.deepPurple.withOpacity(0.5),
                            blurRadius: 30,
                            spreadRadius: 5,
                          ),
                        ],
                      ),
                      child: ClipOval(
                        child: _showAnimal ? _build3DAnimal(context) : _buildPhoto(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                  Text(
                    'Sanjana',
                    style: Theme.of(context).textTheme.displayMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Full-Stack Developer & Machine Learning Enthusiast',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: Colors.grey[400],
                        ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 600),
                    child: Text(
                      'Tap the photo to see a 3D parallax effect! Move your mouse (or drag your finger) across the image to see it track your movement. I am passionate about building applications that make a difference, blending web development, machine learning, and data analytics to solve real-world problems.',
                      style: Theme.of(context).textTheme.bodyLarge,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPhoto() {
    return Image.network(
      'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?q=80&w=600&auto=format&fit=crop', // Placeholder for personal photo
      fit: BoxFit.cover,
    );
  }

  Widget _build3DAnimal(BuildContext context) {
    // Calculate rotation based on mouse position
    final RenderBox? box = context.findRenderObject() as RenderBox?;
    double rx = 0;
    double ry = 0;
    
    if (box != null && _mouseX > 0 && _mouseY > 0) {
      final size = box.size;
      // Map mouse position to -1 to 1 range
      final normalizedX = (_mouseX / size.width) * 2 - 1;
      final normalizedY = (_mouseY / size.height) * 2 - 1;
      
      // Limit rotation angle
      ry = normalizedX * pi / 6; // Max 30 degrees rotation around Y axis
      rx = -normalizedY * pi / 6; // Max 30 degrees rotation around X axis
    }

    return Transform(
      transform: Matrix4.identity()
        ..setEntry(3, 2, 0.001) // perspective
        ..rotateX(rx)
        ..rotateY(ry),
      alignment: FractionalOffset.center,
      child: Image.network(
        'https://images.unsplash.com/photo-1564349683136-5cca1a0ea174?q=80&w=600&auto=format&fit=crop', // Cute dog looking
        fit: BoxFit.cover,
      ),
    );
  }
}
