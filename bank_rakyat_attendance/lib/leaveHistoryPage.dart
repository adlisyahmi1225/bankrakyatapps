import 'package:flutter/material.dart';
import 'mainPageNormalStaff.dart';
import 'applyLeavePage.dart';
import 'leaveStorage.dart';

class LeaveHistoryPage extends StatefulWidget {
  const LeaveHistoryPage({Key? key}) : super(key: key);

  @override
  State<LeaveHistoryPage> createState() => _LeaveHistoryPageState();
}

class _LeaveHistoryPageState extends State<LeaveHistoryPage> {
  @override
  Widget build(BuildContext context) {
    // For demo purposes, we'll use the same LeaveStorage but filter for completed leaves
    // In a real app, you'd have separate storage or API for history
    final historyLeaves = LeaveStorage.leaves.where((leave) =>
      leave.status.toLowerCase() == 'approved' || leave.status.toLowerCase() == 'rejected').toList();

    return Scaffold(
      appBar: AppBar(
        title: Image.asset('assets/bank rakyat logo.JPG', height: 40),
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(0)),
        ),
      ),
      body: Stack(
        children: [
          Opacity(
            opacity: 0.4,
            child: Container(
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/pngwing.com.png'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF2B2C7A), Color(0xFF1E1F5A)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: historyLeaves.isEmpty
                ? _buildEmptyState()
                : _buildLeaveList(historyLeaves),
          ),
        ],
      ),
      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                onTap: () {
                  // Navigate back to appropriate main page
                  // For simplicity, we'll navigate to MainPage, but in real app
                  // you'd check user role and navigate accordingly
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const MainPage()),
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
              Column(
                mainAxisSize: MainAxisSize.min,
                children: const [Icon(Icons.history), SizedBox(height: 4), Text('History')],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.history,
            size: 80,
            color: Colors.white.withOpacity(0.5),
          ),
          const SizedBox(height: 20),
          const Text(
            'No Leave History',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Your completed leave applications\nwill appear here.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white70,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLeaveList(List<LeaveApplication> leaves) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: leaves.length,
      itemBuilder: (context, index) {
        final leave = leaves[index];
        return _buildLeaveCard(leave);
      },
    );
  }

  Widget _buildLeaveCard(LeaveApplication leave) {
    Color statusColor;
    switch (leave.status.toLowerCase()) {
      case 'approved':
        statusColor = Colors.green;
        break;
      case 'rejected':
        statusColor = Colors.red;
        break;
      default:
        statusColor = Colors.grey;
        break;
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      color: Colors.white.withOpacity(0.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  leave.type,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: statusColor),
                  ),
                  child: Text(
                    leave.status,
                    style: TextStyle(
                      color: statusColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildInfoRow('Date', _formatLeaveDates(leave.dates)),
            _buildInfoRow('Period', leave.period),
            _buildInfoRow('Applied', _formatDate(leave.appliedDate)),
            const SizedBox(height: 8),
            const Text(
              'Reason:',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              leave.reason.isNotEmpty ? leave.reason : 'No reason provided',
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Text(
            '$label: ',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 14,
            ),
          ),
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
      return '${sortedDates.first} - ${sortedDates.last} (${dateObjects.length} days)';
    } else {
      return '${sortedDates.join(', ')} (${dateObjects.length} days)';
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
  }
}
