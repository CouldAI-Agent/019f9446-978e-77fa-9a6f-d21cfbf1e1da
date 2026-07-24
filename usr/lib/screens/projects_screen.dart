import 'package:flutter/material.dart';

class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Projects'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          int crossAxisCount = constraints.maxWidth > 1200 ? 3 : constraints.maxWidth > 800 ? 2 : 1;
          
          return GridView.builder(
            padding: const EdgeInsets.all(24),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              childAspectRatio: constraints.maxWidth > 600 ? 1.0 : 0.8,
              crossAxisSpacing: 24,
              mainAxisSpacing: 24,
            ),
            itemCount: _projects.length,
            itemBuilder: (context, index) {
              return ProjectCard(project: _projects[index]);
            },
          );
        },
      ),
    );
  }
}

class ProjectCard extends StatelessWidget {
  final ProjectData project;

  const ProjectCard({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      clipBehavior: Clip.antiAlias,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.deepPurple.shade900,
              Colors.black87,
            ],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                project.title,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                '${project.date} | ${project.association}',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: Colors.deepPurple.shade200,
                    ),
              ),
              const SizedBox(height: 16),
              Text(
                project.description,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      height: 1.5,
                    ),
              ),
              const SizedBox(height: 16),
              ...project.points.map((point) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('• ', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        Expanded(child: Text(point)),
                      ],
                    ),
                  )),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: project.techStack
                    .map((tech) => Chip(
                          label: Text(tech, style: const TextStyle(fontSize: 12)),
                          backgroundColor: Colors.deepPurple.shade800,
                          side: BorderSide.none,
                        ))
                    .toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ProjectData {
  final String title;
  final String date;
  final String association;
  final String description;
  final List<String> points;
  final List<String> techStack;

  const ProjectData({
    required this.title,
    required this.date,
    required this.association,
    required this.description,
    required this.points,
    required this.techStack,
  });
}

const List<ProjectData> _projects = [
  ProjectData(
    title: 'Enhanced Farming Using Machine Learning',
    date: 'Mar 2024 – May 2024',
    association: 'Southern Arkansas University',
    description: 'Applied machine learning, data analytics, and predictive modeling to revolutionize agricultural practices, empowering farmers with data-driven insights for improved efficiency and sustainability.',
    points: [
      'Developed predictive models to analyze soil conditions, weather patterns, and crop health, optimizing resource allocation.',
      'Implemented data-driven decision-making by processing large datasets using Python, SQL, and machine learning algorithms to provide actionable insights.',
      'Enhanced sustainability by leveraging AI-driven analytics to promote environmentally responsible farming practices.',
      'Utilized advanced visualization tools to present insights, enabling farmers to make informed, strategic decisions.'
    ],
    techStack: ['Python', 'SQL', 'Machine Learning', 'Data Analytics', 'AI', 'Predictive Modeling', 'Data Visualization'],
  ),
  ProjectData(
    title: 'Integrated Library System (ILS) Implementation',
    date: 'Mar 2024 – Apr 2024',
    association: 'Southern Arkansas University',
    description: 'Led the successful implementation of an Integrated Library System (ILS) to modernize library operations and enhance patron services, driving improved user engagement and satisfaction. Leveraged expertise in SQL, data migration, JavaScript, and project management to ensure seamless system integration.',
    points: [
      'Configured software and migrated legacy data to the new ILS, ensuring data integrity and accessibility.',
      'Optimized cataloging workflows using automation and database management, enhancing access to electronic resources and streamlining operations.',
      'Utilized problem-solving and analytical skills to troubleshoot implementation challenges, improving system reliability and user experience.'
    ],
    techStack: ['SQL', 'JavaScript', 'Data Migration', 'Database Management', 'System Integration', 'User Training', 'Project Management'],
  ),
  ProjectData(
    title: 'Job Application Tracker — Full-Stack Web App',
    date: 'Recent',
    association: 'Personal Project',
    description: 'To strengthen my real-time development skills, I created a complete web application that allows users to add job applications, update statuses, and track history — all with secure authentication and a clean UI.',
    points: [
      'Developed a full-stack tracking solution deployed on Vercel.',
      'Integrated Supabase for secure authentication and PostgreSQL database management.',
      'Designed a responsive and clean UI using Tailwind CSS.'
    ],
    techStack: ['Next.js', 'JavaScript', 'Supabase', 'PostgreSQL', 'Tailwind CSS', 'Vercel', 'GitHub'],
  ),
];
