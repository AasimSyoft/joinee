import '../../../../../common_libs.dart';
import 'listing_details_screen.dart';

class MatchesScreen extends StatelessWidget {
  const MatchesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tabs = [
      '💼 Job Opportunities',
      '👥 Job Seekers',
      '📋 Job Services',
      '🏢 Companies',
      '🎯 Career Tools',
    ];

    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Matches'),
          bottom: TabBar(
            isScrollable: true,
            indicatorSize: TabBarIndicatorSize.tab,
            tabAlignment: TabAlignment.start,
            tabs: tabs.map((tab) => Tab(text: tab)).toList(),
          ),
        ),
        body: TabBarView(
          children: [
            _buildJobOpportunitiesTab(context),
            _buildJobSeekersTab(context),
            _buildJobServicesTab(context),
            _buildCompaniesTab(context),
            _buildCareerToolsTab(context),
          ],
        ),
      ),
    );
  }

  Widget _buildJobOpportunitiesTab(BuildContext context) {
    final jobCards = [
      {
        'title': 'Senior Flutter Developer',
        'description':
            'Looking for an experienced Flutter developer to join our mobile team. Remote work available, competitive salary.',
        'company': 'TechCorp Solutions',
        'salary': '₹15-25 LPA',
        'location': 'Remote',
        'experience': '3+ years',
      },
      {
        'title': 'UI/UX Designer',
        'description':
            'Creative designer needed for mobile app projects. Portfolio required, Figma expertise preferred.',
        'company': 'InnovateTech',
        'salary': '₹12-18 LPA',
        'location': 'Bengaluru',
        'experience': '2+ years',
      },
      {
        'title': 'Product Manager',
        'description':
            'Lead product strategy and roadmap for innovative SaaS platform. Agile experience required.',
        'company': 'StartupXYZ',
        'salary': '₹18-30 LPA',
        'location': 'Mumbai',
        'experience': '5+ years',
      },
      {
        'title': 'Data Scientist',
        'description':
            'Machine learning expert to build predictive models and data analytics solutions.',
        'company': 'DataCorp',
        'salary': '₹20-35 LPA',
        'location': 'Hyderabad',
        'experience': '4+ years',
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: jobCards.length,
      itemBuilder: (context, index) {
        final job = jobCards[index];
        return InkWell(
          onTap: () {
            Navigator.of(context, rootNavigator: true).push(
              MaterialPageRoute(
                builder: (context) => const ListingDetailsScreen(),
              ),
            );
          },
          child: Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border.all(color: context.theme.dividerColor),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  job['title']!,
                  style: context.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                gap8,
                Text(
                  job['company']!,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                gap8,
                Row(
                  children: [
                    Icon(Icons.location_on_outlined, size: 16, color: Colors.grey[600]),
                    gap4,
                    Text(
                      job['location']!,
                      style: context.textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
                    ),
                    gap16,
                    Icon(Icons.work_outline, size: 16, color: Colors.grey[600]),
                    gap4,
                    Text(
                      job['experience']!,
                      style: context.textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
                    ),
                  ],
                ),
                gap8,
                Text(
                  job['description']!,
                  style: context.textTheme.bodyMedium,
                ),
                gap8,
                Text(
                  job['salary']!,
                  style: context.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                gap16,
                Row(
                  children: [
                    Expanded(
                      child: FilledButton(
                        onPressed: () {
                          // Handle apply action
                        },
                        child: const Text('Apply Now'),
                      ),
                    ),
                    gap16,
                    OutlinedButton(
                      onPressed: () {
                        // Handle save action
                      },
                      child: const Text('Save'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildJobSeekersTab(BuildContext context) {
    final jobSeekerCards = [
      {
        'title': 'Sarah Johnson',
        'description':
            'Senior Flutter Developer with 5+ years experience. Specializes in mobile app development and team leadership.',
        'expertise': 'Flutter, Dart, Mobile Development',
        'rating': '4.9',
        'experience': '5+ years',
        'location': 'Remote',
      },
      {
        'title': 'Michael Chen',
        'description':
            'Full-stack developer with expertise in React, Node.js, and cloud architecture. Open to new opportunities.',
        'expertise': 'React, Node.js, Cloud Architecture',
        'rating': '4.8',
        'experience': '4+ years',
        'location': 'Bengaluru',
      },
      {
        'title': 'Emily Rodriguez',
        'description':
            'UI/UX Designer with strong portfolio in mobile and web design. Passionate about user-centered design.',
        'expertise': 'UI/UX Design, Figma, Prototyping',
        'rating': '4.7',
        'experience': '3+ years',
        'location': 'Mumbai',
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: jobSeekerCards.length,
      itemBuilder: (context, index) {
        final jobSeeker = jobSeekerCards[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(color: context.theme.dividerColor),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 25,
                    backgroundImage: NetworkImage(
                      'https://picsum.photos/100/100?random=${200 + index}',
                    ),
                    onBackgroundImageError: (exception, stackTrace) {},
                    child: Container(),
                  ),
                  gap16,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          jobSeeker['title']!,
                          style: context.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        gap4,
                        Row(
                          children: [
                            Icon(
                              Icons.star,
                              size: 16,
                              color: Colors.amber[600],
                            ),
                            gap4,
                            Text(
                              jobSeeker['rating']!,
                              style: context.textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              gap12,
              Row(
                children: [
                  Icon(Icons.location_on_outlined, size: 16, color: Colors.grey[600]),
                  gap4,
                  Text(
                    jobSeeker['location']!,
                    style: context.textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
                  ),
                  gap16,
                  Icon(Icons.work_outline, size: 16, color: Colors.grey[600]),
                  gap4,
                  Text(
                    jobSeeker['experience']!,
                    style: context.textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
                  ),
                ],
              ),
              gap8,
              Text(
                jobSeeker['expertise']!,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colorScheme.primary,
                  fontWeight: FontWeight.w500,
                ),
              ),
              gap8,
              Text(
                jobSeeker['description']!,
                style: context.textTheme.bodyMedium,
              ),
              gap16,
              Row(
                children: [
                  Expanded(
                    child: FilledButton(
                      onPressed: () {
                        // Handle contact action
                      },
                      child: const Text('Contact Job Seeker'),
                    ),
                  ),
                  gap16,
                  OutlinedButton(
                    onPressed: () {
                      // Handle view profile action
                    },
                    child: const Text('View Profile'),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildJobServicesTab(BuildContext context) {
    final jobServiceCards = [
      {
        'title': 'Resume Writing Service',
        'description':
            'Professional resume writing and optimization for job applications. ATS-friendly formats.',
        'price': '₹2,999',
        'provider': 'CareerBoost Pro',
        'rating': '4.9',
      },
      {
        'title': 'Interview Preparation',
        'description':
            'One-on-one interview coaching and mock interviews. Industry-specific guidance.',
        'price': '₹1,500/session',
        'provider': 'InterviewMaster',
        'rating': '4.8',
      },
      {
        'title': 'LinkedIn Profile Optimization',
        'description':
            'Optimize your LinkedIn profile for better visibility and networking opportunities.',
        'price': '₹1,999',
        'provider': 'LinkedIn Pro',
        'rating': '4.7',
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: jobServiceCards.length,
      itemBuilder: (context, index) {
        final jobService = jobServiceCards[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(color: context.theme.dividerColor),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        'https://picsum.photos/100/100?random=${500 + index}',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return ColoredBox(
                            color: context.colorScheme.primaryContainer,
                            child: Icon(
                              Icons.build,
                              color: context.colorScheme.onPrimaryContainer,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  gap16,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          jobService['title']!,
                          style: context.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        gap4,
                        Row(
                          children: [
                            Icon(
                              Icons.star,
                              size: 16,
                              color: Colors.amber[600],
                            ),
                            gap4,
                            Text(
                              jobService['rating']!,
                              style: context.textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              gap12,
              Text(
                jobService['provider']!,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colorScheme.primary,
                  fontWeight: FontWeight.w500,
                ),
              ),
              gap8,
              Text(
                jobService['description']!,
                style: context.textTheme.bodyMedium,
              ),
              gap8,
              Text(
                jobService['price']!,
                style: context.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              gap16,
              Row(
                children: [
                  Expanded(
                    child: FilledButton(
                      onPressed: () {
                        // Handle book service action
                      },
                      child: const Text('Book Service'),
                    ),
                  ),
                  gap16,
                  OutlinedButton.icon(
                    onPressed: () {
                      // Handle get quote action
                    },
                    icon: const Icon(Icons.request_quote),
                    label: const Text('Get Quote'),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCompaniesTab(BuildContext context) {
    final companyCards = [
      {
        'title': 'TechCorp Solutions',
        'description':
            'Leading technology company specializing in mobile app development and AI solutions. 500+ employees.',
        'industry': 'Technology',
        'location': 'Bengaluru',
        'size': '500+ employees',
        'rating': '4.6',
      },
      {
        'title': 'InnovateTech',
        'description':
            'Startup focused on innovative design solutions and user experience optimization.',
        'industry': 'Design & UX',
        'location': 'Mumbai',
        'size': '50-100 employees',
        'rating': '4.4',
      },
      {
        'title': 'DataCorp Analytics',
        'description':
            'Data science and machine learning company helping businesses make data-driven decisions.',
        'industry': 'Data Science',
        'location': 'Hyderabad',
        'size': '200+ employees',
        'rating': '4.7',
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: companyCards.length,
      itemBuilder: (context, index) {
        final company = companyCards[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(color: context.theme.dividerColor),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 25,
                    backgroundImage: NetworkImage(
                      'https://picsum.photos/100/100?random=${300 + index}',
                    ),
                    onBackgroundImageError: (exception, stackTrace) {},
                    child: Container(),
                  ),
                  gap16,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          company['title']!,
                          style: context.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        gap4,
                        Row(
                          children: [
                            Icon(
                              Icons.star,
                              size: 16,
                              color: Colors.amber[600],
                            ),
                            gap4,
                            Text(
                              company['rating']!,
                              style: context.textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              gap12,
              Row(
                children: [
                  Icon(Icons.location_on_outlined, size: 16, color: Colors.grey[600]),
                  gap4,
                  Text(
                    company['location']!,
                    style: context.textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
                  ),
                  gap16,
                  Icon(Icons.business, size: 16, color: Colors.grey[600]),
                  gap4,
                  Text(
                    company['size']!,
                    style: context.textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
                  ),
                ],
              ),
              gap8,
              Text(
                company['industry']!,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colorScheme.primary,
                  fontWeight: FontWeight.w500,
                ),
              ),
              gap8,
              Text(
                company['description']!,
                style: context.textTheme.bodyMedium,
              ),
              gap16,
              Row(
                children: [
                  Expanded(
                    child: FilledButton(
                      onPressed: () {
                        // Handle contact action
                      },
                      child: const Text('Contact Company'),
                    ),
                  ),
                  gap16,
                  OutlinedButton(
                    onPressed: () {
                      // Handle view profile action
                    },
                    child: const Text('View Profile'),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCareerToolsTab(BuildContext context) {
    final careerToolCards = [
      {
        'title': 'AI Resume Builder',
        'description':
            'AI-powered resume builder that creates ATS-friendly resumes tailored to your industry.',
        'type': 'Tool',
        'rating': '4.9',
        'features': ['ATS Optimized', 'Industry Templates', 'Real-time Feedback'],
      },
      {
        'title': 'Interview Question Bank',
        'description':
            'Comprehensive database of interview questions organized by role and industry.',
        'type': 'Resource',
        'rating': '4.7',
        'features': ['Role-specific', 'Industry-focused', 'Sample Answers'],
      },
      {
        'title': 'Salary Negotiation Guide',
        'description':
            'Step-by-step guide to negotiating better salaries and benefits packages.',
        'type': 'Guide',
        'rating': '4.8',
        'features': ['Negotiation Tips', 'Market Data', 'Scripts'],
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: careerToolCards.length,
      itemBuilder: (context, index) {
        final tool = careerToolCards[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(color: context.theme.dividerColor),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: context.colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      Icons.psychology,
                      color: context.colorScheme.onPrimaryContainer,
                      size: 24,
                    ),
                  ),
                  gap16,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          tool['title'].toString(),
                          style: context.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        gap4,
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: context.colorScheme.secondaryContainer,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                tool['type'].toString(),
                                style: context.textTheme.bodySmall?.copyWith(
                                  color: context.colorScheme.onSecondaryContainer,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            gap8,
                            Icon(
                              Icons.star,
                              size: 16,
                              color: Colors.amber[600],
                            ),
                            gap4,
                            Text(
                              tool['rating'].toString(),
                              style: context.textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              gap12,
              Text(
                tool['description'].toString(),
                style: context.textTheme.bodyMedium,
              ),
              gap12,
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: (tool['features'] as List<dynamic>).map((feature) => Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: context.colorScheme.primaryContainer.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    feature.toString(),
                    style: context.textTheme.bodySmall?.copyWith(
                      color: context.colorScheme.primary,
                      fontSize: 11,
                    ),
                  ),
                )).toList(),
              ),
              gap16,
              Row(
                children: [
                  Expanded(
                    child: FilledButton(
                      onPressed: () {
                        // Handle try tool action
                      },
                      child: const Text('Try Tool'),
                    ),
                  ),
                  gap16,
                  OutlinedButton(
                    onPressed: () {
                      // Handle learn more action
                    },
                    child: const Text('Learn More'),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
