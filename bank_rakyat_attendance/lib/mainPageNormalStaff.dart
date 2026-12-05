import 'package:flutter/material.dart';
import 'applyLeavePage.dart';
import 'signInPage.dart';
import 'leaveStatusPage.dart';
import 'leaveHistoryPage.dart';
import 'onLeavePage.dart';
import 'leaveStorage.dart';

class MainPage extends StatefulWidget {
  const MainPage({Key? key}) : super(key: key);

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  void _onBottomNavTap(int index) {
    setState(() => _selectedIndex = index);
    // Navigate to Apply Leave page when the middle tab is tapped
    if (index == 1) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const ApplyLeavePage()),
      );
    } else if (index == 2) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const LeaveStatusPage()),
      );
    }
  }

  Widget _buildDashboardTile(IconData icon, String title, {Color? color}) {
    return GestureDetector(
      onTap: () {
        // TODO: tile action
      },
      child: Container(
        decoration: BoxDecoration(
          color: color ?? Colors.orange.shade700,
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 28, color: Colors.black87),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.black87,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _whoOnLeaveCard(String name, String dateRange) {
    return Container(
      width: 120,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.orange.shade200,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          const CircleAvatar(
            radius: 20,
            child: Icon(Icons.person),
          ),
          const SizedBox(height: 8),
          Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text(dateRange, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  String _formatLeaveDates(List<String> dates) {
    if (dates.isEmpty) return '';
    if (dates.length == 1) return dates.first;
    
    // Sort dates
    final sortedDates = List<String>.from(dates)..sort();
    
    // Check if dates are consecutive
    final dateObjects = sortedDates.map((d) => DateTime.parse(d.replaceAll('-', '-'))).toList();
    bool isConsecutive = true;
    for (int i = 1; i < dateObjects.length; i++) {
      final diff = dateObjects[i].difference(dateObjects[i-1]).inDays;
      if (diff != 1) {
        isConsecutive = false;
        break;
      }
    }
    
    if (isConsecutive && dateObjects.length > 1) {
      return '${sortedDates.first} - ${sortedDates.last}';
    } else {
      return sortedDates.join(', ');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color.from(alpha: 1, red: 1, green: 1, blue: 1),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => FrontPage()),
            );
          },
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/bank rakyat logo.JPG',
              height: 40,
              errorBuilder: (c, e, s) => const SizedBox.shrink(),
            ),
          ],
        ),
        centerTitle: true,
        actions: [const SizedBox(width: 48)],
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(0)),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Column(
                  children: [
                    const CircleAvatar(
                      radius: 36,
                      backgroundColor: Colors.grey,
                      child: Icon(Icons.person, size: 36),
                    ),
                    const SizedBox(height: 8),
                    const Text('Welcome back ,', style: TextStyle(fontSize: 14)),
                    const SizedBox(height: 4),
                    Text(CurrentUser.user?.name ?? 'Staff Member', style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 14),
                  ],
                ),
              ),

              // Dashboard label and Leave history button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Dashboard', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const LeaveHistoryPage()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      elevation: 2,
                    ),
                    child: const Text('Leave history ➜'),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Dashboard grid
              GridView.count(
                crossAxisCount: 3,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 10,
                mainAxisSpacing: 2.5,
                childAspectRatio: 1.3,
                children: [
                  _buildDashboardTile(Icons.beach_access, 'Annual'),
                  _buildDashboardTile(Icons.local_hospital, 'Medical'),
                  _buildDashboardTile(Icons.warning, 'Emergency'),
                  _buildDashboardTile(Icons.family_restroom, 'Compassion'),
                  _buildDashboardTile(Icons.favorite, 'Marriage'),
                  _buildDashboardTile(Icons.pregnant_woman, 'Maternity'),
                  _buildDashboardTile(Icons.assignment, 'Mandate'),
                  Container(),
                  Container(),
                ],
              ),
              const SizedBox(height: 10),

              // Who's on leave
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Who's on leave ?", style: TextStyle(fontWeight: FontWeight.bold)),
                  TextButton(onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const OnLeavePage()),
                    );
                  }, child: const Text('Full List')),
                ],
              ),
              const SizedBox(height: 8),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: LeaveStorage.leaves
                      .where((leave) => leave.status == 'Approved')
                      .map((leave) => _whoOnLeaveCard(leave.name, _formatLeaveDates(leave.dates),))
                      .toList(),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onBottomNavTap,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.add_circle_outline), label: 'Apply leave'),
          BottomNavigationBarItem(icon: Icon(Icons.list_alt), label: 'Leave status'),
        ],
      ),
    );
  }
}
