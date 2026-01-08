import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Microsoft Teams',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
      ),
      home: const LayoutWidgets(),
    );
  }
}

class LayoutWidgets extends StatefulWidget {
  const LayoutWidgets({super.key});

  @override
  State<LayoutWidgets> createState() => _LayoutWidgetsState();
}

class _LayoutWidgetsState extends State<LayoutWidgets> {
  int _selectedIndex = 0; // Default to 'Teams' tab

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // Left Sidebar (Navigation Rail)
          NavigationRail(
            backgroundColor: const Color(0xFFEBEBEB),
            selectedIndex: _selectedIndex,
            onDestinationSelected: (int index) {
              setState(() {
                _selectedIndex = index;
              });
            },
            labelType: NavigationRailLabelType.all,
            selectedLabelTextStyle: const TextStyle(
              color: Color(0xFF444791), // Teams purple close match
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
            unselectedLabelTextStyle: const TextStyle(
              color: Color(0xFF616161),
              fontSize: 10,
            ),
            selectedIconTheme: const IconThemeData(color: Color(0xFF444791)),
            unselectedIconTheme: const IconThemeData(color: Color(0xFF616161)),
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.group_outlined),
                selectedIcon: Icon(Icons.group),
                label: Text('Teams'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.notifications_outlined),
                selectedIcon: Icon(Icons.notifications),
                label: Text('Activity'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.chat_bubble_outline),
                selectedIcon: Icon(Icons.chat_bubble),
                label: Text('Chat'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.assignment_outlined),
                selectedIcon: Icon(Icons.assignment),
                label: Text('Assignments'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.calendar_today_outlined),
                selectedIcon: Icon(Icons.calendar_today),
                label: Text('Calendar'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.call_outlined),
                selectedIcon: Icon(Icons.call),
                label: Text('Calls'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.cloud_outlined),
                selectedIcon: Icon(Icons.cloud),
                label: Text('OneDrive'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.language), // Viva Engage proxy
                selectedIcon: Icon(Icons.language),
                label: Text('Viva Engage'),
              ),
            ],
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const Icon(Icons.more_horiz, color: Color(0xFF616161)),
                const SizedBox(height: 16),

                // Apps Item
                Column(
                  children: const [
                    Icon(Icons.add_box_outlined, color: Color(0xFF616161)),
                    SizedBox(height: 4),
                    Text(
                      'Apps',
                      style: TextStyle(
                        color: Color(0xFF616161),
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),

          // Main Content Area
          Expanded(
            child: Container(
              color: Colors.white,
              child: Column(
                children: [
                  // Top Bar
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24.0,
                      vertical: 16.0,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Teams',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Row(
                          children: [
                            IconButton(
                              onPressed: () {},
                              icon: const Icon(Icons.more_horiz),
                            ),
                            const SizedBox(width: 8),
                            ElevatedButton.icon(
                              onPressed: () {},
                              icon: const Icon(
                                Icons.group_add_outlined,
                                size: 18,
                              ),
                              label: const Text('Join or create team'),
                              style: ElevatedButton.styleFrom(
                                foregroundColor: Colors.black87,
                                backgroundColor: Colors.white,
                                elevation: 0,
                                side: BorderSide(color: Colors.grey.shade300),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Divider(height: 1),

                  // Scrollable Content
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Classes Section Header
                          InkWell(
                            onTap: () {},
                            child: Row(
                              children: const [
                                Icon(
                                  Icons.keyboard_arrow_down,
                                  color: Colors.grey,
                                ),
                                SizedBox(width: 8),
                                Text(
                                  'Classes',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black87,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),

                          // Grid of Teams
                          LayoutBuilder(
                            builder: (context, constraints) {
                              return Wrap(
                                spacing: 16,
                                runSpacing: 16,
                                children: [
                                  _buildTeamCard(
                                    "JCB_CTMOBPGL_INF221",
                                    Icons.smartphone,
                                    Colors.blue.shade300,
                                  ),
                                  _buildTeamCard(
                                    "JCB_CTMOBPGL_INF223",
                                    Icons.smartphone,
                                    Colors.purple.shade300,
                                  ),
                                  _buildTeamCard(
                                    "JCB_CTSYSINL_INF221",
                                    Icons.settings_system_daydream,
                                    Colors.orange.shade300,
                                  ),
                                  _buildTeamCard(
                                    "JCB_CCPRGG1L_COM242",
                                    Icons.code,
                                    Colors.indigo.shade300,
                                  ),
                                  _buildTeamCard(
                                    "JCB_CTMOBPGL_INF222",
                                    Icons.smartphone,
                                    Colors.pink.shade300,
                                  ),
                                ],
                              );
                            },
                          ),

                          const SizedBox(height: 32),
                          // Teams Section
                          InkWell(
                            onTap: () {},
                            child: Row(
                              children: const [
                                Icon(
                                  Icons.keyboard_arrow_right,
                                  color: Colors.grey,
                                ),
                                SizedBox(width: 8),
                                Text(
                                  'Teams',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black87,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTeamCard(String title, IconData icon, Color iconColor) {
    return Container(
      width: 260,
      height: 130,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(
          4,
        ), // Slightly sharper corners matching Teams
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          // Top part of card
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Icon/Image placeholder
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: const Color(
                        0xFF1F1F1F,
                      ), // Dark background for the icon
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Icon(icon, color: iconColor, size: 28),
                  ),
                  const SizedBox(width: 12),
                  // Title
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  // More menu
                  const Icon(Icons.more_horiz, color: Colors.black54, size: 20),
                ],
              ),
            ),
          ),
          // Bottom row icons
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: const [
                // Notebook/Page icon
                Icon(
                  Icons.description_outlined,
                  size: 18,
                  color: Color(0xFF616161),
                ),
                SizedBox(width: 16),
                // Backpack/Class icon
                Icon(
                  Icons.folder_open_outlined,
                  size: 18,
                  color: Color(0xFF616161),
                ),
                SizedBox(width: 16),
                // Edit/Assignment icon
                Icon(
                  Icons.assignment_outlined,
                  size: 18,
                  color: Color(0xFF616161),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
