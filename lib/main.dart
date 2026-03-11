  import 'package:flutter/material.dart';

  void main() {
    runApp(const MyApp());
  }

  class MyApp extends StatelessWidget {
    const MyApp({super.key});

    @override
    Widget build(BuildContext context) {
      return MaterialApp(
        title: 'Fashion Shop',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.purple,
            brightness: Brightness.light,
          ),
          useMaterial3: true,
          cardTheme: const CardThemeData(
            elevation: 3,
            shadowColor: Colors.purple,
            surfaceTintColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(16)),
            ),
          ),
        ),
        home: const CourseGridPage(),
      );
    }
  }

  class Course {
    final String id;
    final String title;
    final String level;
    final double price;
    final String imageUrl;

    Course({
      required this.id,
      required this.title,
      required this.level,
      required this.price,
      required this.imageUrl,
    });
  }

 final List<Course> sampleCourses = [
  Course(
    id: '1',
    title: 'Ferrari 488 GTB',
    level: 'Super Car',
    price: 12990000,
    imageUrl:
        'https://images.unsplash.com/photo-1503736334956-4c8f8e92946d?auto=format&fit=crop&w=800',
  ),
  Course(
    id: '2',
    title: 'Lamborghini Aventador',
    level: 'Super Car',
    price: 18990000,  
    imageUrl:
        'https://images.unsplash.com/photo-1525609004556-c46c7d6cf023?auto=format&fit=crop&w=800',
  ),
  Course(
    id: '3',
    title: 'Porsche 911 Turbo S',
    level: 'Super Car',
    price: 13500000,
    imageUrl:
        'https://images.unsplash.com/photo-1503376780353-7e6692767b70?auto=format&fit=crop&w=800',
  ),
  Course(
    id: '4',
    title: 'Nissan GT-R R35',
    level: 'Sports Car',
    price: 5990000,
    imageUrl:
        'https://img.icarcdn.com/one2car-news/body/000000193427_2b7ec8c2_a77e_4a44_b3e5_c9e3c56eda18.jpeg',
  ),
  Course(
    id: '5',
    title: 'BMW i8 Roadster',
    level: 'Hybrid Sports',
    price: 6890000,
    imageUrl:
        'https://images.unsplash.com/photo-1502877338535-766e1452684a?auto=format&fit=crop&w=800',
  ),
  Course(
    id: '6',
    title: 'Audi R8 V10',
    level: 'Super Car',
    price: 12900000,
    imageUrl:
        'https://hips.hearstapps.com/hmg-prod/images/2023-audi-r8-gt-front-three-quarters-motion-3-1664827965.jpg?crop=0.684xw:0.577xh;0.0321xw,0.281xh&resize=2048:*',
  ),
];



  class CourseGridPage extends StatefulWidget {
    const CourseGridPage({super.key});

    @override
    State<CourseGridPage> createState() => _CourseGridPageState();
  }

  class _CourseGridPageState extends State<CourseGridPage> {
    Course? _selectedCourse;

    @override
    Widget build(BuildContext context) {
      return LayoutBuilder(
        builder: (context, constraints) {
          final maxWidth = constraints.maxWidth;

          int crossAxisCount;
          if (maxWidth < 600) {
            crossAxisCount = 1;
          } else if (maxWidth < 900) {
            crossAxisCount = 2;
          } else {
            crossAxisCount = 3;
          }

          return Scaffold(
            backgroundColor: Colors.purple.shade50,
            appBar: AppBar(
              backgroundColor: Colors.purple,
              foregroundColor: Colors.white,
              title: const Text("Fashion Collection"),
            ),
            body: maxWidth >= 900 && _selectedCourse != null
                ? _buildWideLayout()
                : _buildGrid(crossAxisCount),
          );
        },
      );
    }

    Widget _buildGrid(int crossAxisCount) {
      return GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.7,
        ),
        itemCount: sampleCourses.length,
        itemBuilder: (context, index) {
          final course = sampleCourses[index];
          return _CourseCard(
            course: course,
            onTap: () {
              setState(() => _selectedCourse = course);

              if (MediaQuery.of(context).size.width < 900) {
                _showDetailDialog(course);
              }
            },
          );
        },
      );
    }

    Widget _buildWideLayout() {
      return Row(
        children: [
          Expanded(
            flex: 3,
            child: _buildGrid(2),
          ),
          Container(
            width: 1,
            color: Colors.purple.shade200,
          ),
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: _CourseDetailPanel(course: _selectedCourse!),
            ),
          )
        ],
      );
    }

    void _showDetailDialog(Course course) {
      showDialog(
        context: context,
        builder: (_) => Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: SingleChildScrollView(
              child: _CourseDetailPanel(course: course),
            ),
          ),
        ),
      );
    }
  }

  class _CourseCard extends StatelessWidget {
    final Course course;
    final VoidCallback onTap;

    const _CourseCard({
      required this.course,
      required this.onTap,
    });

    @override
    Widget build(BuildContext context) {
      return GestureDetector(
        onTap: onTap,
        child: Card(
          elevation: 6,
          child: Column(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                  child: Image.network(
                    course.imageUrl,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      course.title,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.purple.shade900,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Chip(
                      label: Text(course.level),
                      backgroundColor: Colors.purple.shade100,
                      labelStyle: const TextStyle(color: Colors.purple),
                      visualDensity: VisualDensity.compact,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${course.price.toStringAsFixed(0)} THB',
                      style: TextStyle(
                        color: Colors.purple.shade700,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }
  }

  class _CourseDetailPanel extends StatelessWidget {
    final Course course;
    const _CourseDetailPanel({required this.course});

    @override
    Widget build(BuildContext context) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            course.title,
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Colors.purple.shade800,
            ),
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(
              course.imageUrl,
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Chip(
                label: Text(course.level),
                backgroundColor: Colors.purple.shade100,
                labelStyle: const TextStyle(color: Colors.purple),
              ),
              const SizedBox(width: 10),
              Text(
                '${course.price.toStringAsFixed(0)} THB',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.purple.shade700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            "Product Description",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: Colors.purple.shade900,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            "Premium selected fashion item. Designed for high comfort and modern style.",
          ),
          const SizedBox(height: 30),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.purple,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              onPressed: () {},
              child: const Text(
                "Add to Cart",
                style: TextStyle(fontSize: 18),
              ),
            ),
          ),
        ],
      );
    }
  }
