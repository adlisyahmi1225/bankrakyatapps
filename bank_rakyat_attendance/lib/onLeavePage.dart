import 'package:flutter/material.dart';
import 'leaveStorage.dart';
import 'mainPageNormalStaff.dart';
import 'applyLeavePage.dart';
import 'leaveStatusPage.dart';

class OnLeavePage extends StatefulWidget {
  const OnLeavePage({Key? key}) : super(key: key);

  @override
  State<OnLeavePage> createState() => _OnLeavePageState();
}

class _OnLeavePageState extends State<OnLeavePage> {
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
      return '${sortedDates.first} - ${sortedDates.last} (${dateObjects.length} days)';
    } else {
      return '${sortedDates.join(', ')} (${dateObjects.length} days)';
    }
  }

  @override
  Widget build(BuildContext context) {
    // Get approved leaves (staff who are actually on leave)
    final onLeaveStaff = LeaveStorage.leaves
        .where((leave) => leave.status == 'Approved')
        .map((leave) => {
              'name': leave.name,
              'department': leave.department,
              'leaveType': leave.type,
              'date': _formatLeaveDates(leave.dates),
            })
        .toList();

    return Scaffold(
      backgroundColor: Color.fromARGB(255, 2, 0, 128),
      appBar: AppBar(
        title: Image.asset('assets/bank rakyat logo.JPG', height: 40),
        centerTitle: true,
      ),
      body: onLeaveStaff.isEmpty
          ? const Center(child: Text('No staff on leave'))
          : ListView.builder(
              padding: const EdgeInsets.all(8.0),
              itemCount: onLeaveStaff.length,
              itemBuilder: (context, index) {
                final staff = onLeaveStaff[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8.0),
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Text(staff['name']![0]),
                    ),
                    title: Text(staff['name']!),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Department: ${staff['department']}'),
                        Text('Leave Type: ${staff['leaveType']}'),
                        Text('Date: ${staff['date']}'),
                      ],
                    ),
                  ),
                );
              },
            ),
      bottomNavigationBar: Container(
        height: 60,
        color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            InkWell(
              onTap: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const MainPage()),
                  (route) => false,
                );
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: const [Icon(Icons.home), SizedBox(height: 4), Text('Home')],
              ),
            ),
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ApplyLeavePage()),
                );
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: const [Icon(Icons.add_circle_outline), SizedBox(height: 4), Text('Apply leave')],
              ),
            ),
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const LeaveStatusPage()),
                );
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: const [Icon(Icons.list_alt), SizedBox(height: 4), Text('Leave status')],
              ),
            ),
          ],
        ),
      ),
    );
  }
}