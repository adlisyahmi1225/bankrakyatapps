import 'package:flutter/material.dart';
import 'leaveStorage.dart';
import 'leaveStatusPageManager.dart';

class ApproveLeavePage extends StatefulWidget {
  const ApproveLeavePage({Key? key}) : super(key: key);

  @override
  State<ApproveLeavePage> createState() => _ApproveLeavePageState();
}

class _ApproveLeavePageState extends State<ApproveLeavePage> {
  @override
  Widget build(BuildContext context) {
    // Get pending leave applications
    final pendingLeaves = LeaveStorage.leaves.toList();

    return Scaffold(
      appBar: AppBar(
        title: Image.asset('assets/bank rakyat logo.JPG', height: 40),
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
        centerTitle: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(0)),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF2B2C7A), Color(0xFF1E1F5A)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: pendingLeaves.isEmpty
            ? const Center(
                child: Text(
                  'No leave applications',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: pendingLeaves.length,
                itemBuilder: (context, index) {
                  final leave = pendingLeaves[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.white24),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.person, color: Colors.white),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    leave.name,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    '${leave.staffId} • ${leave.department}',
                                    style: const TextStyle(
                                      color: Colors.white70,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _buildDetailRow('Type:', leave.type),
                        _buildDetailRow('Date:', _formatLeaveDates(leave.dates)),
                        _buildDetailRow('Period:', leave.period),
                        _buildDetailRow('Applied:', '${leave.appliedDate.day}/${leave.appliedDate.month}/${leave.appliedDate.year}'),
                        const SizedBox(height: 8),
                        const Text(
                          'Reason:',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          leave.reason.isNotEmpty ? leave.reason : 'No reason provided',
                          style: const TextStyle(color: Colors.white70),
                        ),
                        const SizedBox(height: 16),
                        if (leave.status == 'Pending') ...[
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              ElevatedButton(
                                onPressed: () => _updateLeaveStatus(leave, 'Rejected'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.red,
                                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                                ),
                                child: const Text('Reject'),
                              ),
                              const SizedBox(width: 12),
                              ElevatedButton(
                                onPressed: () => _updateLeaveStatus(leave, 'Approved'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.green,
                                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                                ),
                                child: const Text('Approve'),
                              ),
                            ],
                          ),
                        ] else ...[
                          Center(
                            child: Text(
                              'Status: ${leave.status}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  );
                },
              ),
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
                  Navigator.pop(context);
                },
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: const [Icon(Icons.home), SizedBox(height: 4), Text('Home')],
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: const [Icon(Icons.add_circle_outline), SizedBox(height: 4), Text('Approve leave')],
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

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            value,
            style: const TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }

  void _updateLeaveStatus(LeaveApplication leave, String newStatus) {
    LeaveStorage.updateLeaveStatus(leave, newStatus);
    setState(() {});

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Leave application $newStatus'),
        backgroundColor: newStatus == 'Approved' ? Colors.green : Colors.red,
      ),
    );
  }
}
