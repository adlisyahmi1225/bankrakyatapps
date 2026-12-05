class LeaveApplication {
  final String staffId;
  final String name;
  final String department;
  final String type;
  final List<String> dates;
  final String period;
  final String reason;
  final String status;
  final DateTime appliedDate;

  LeaveApplication({
    required this.staffId,
    required this.name,
    required this.department,
    required this.type,
    required this.dates,
    required this.period,
    required this.reason,
    required this.status,
    required this.appliedDate,
  });
}

class LeaveStorage {
  static final List<LeaveApplication> _leaves = [];

  static List<LeaveApplication> get leaves => _leaves;

  static void addLeave(LeaveApplication leave) {
    _leaves.add(leave);
  }

  static void updateLeaveStatus(LeaveApplication leave, String newStatus) {
    final index = _leaves.indexOf(leave);
    if (index != -1) {
      final updatedLeave = LeaveApplication(
        staffId: leave.staffId,
        name: leave.name,
        department: leave.department,
        type: leave.type,
        dates: leave.dates,
        period: leave.period,
        reason: leave.reason,
        status: newStatus,
        appliedDate: leave.appliedDate,
      );
      _leaves[index] = updatedLeave;
    }
  }

  static void clearLeaves() {
    _leaves.clear();
  }
}