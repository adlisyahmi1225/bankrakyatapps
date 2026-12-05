import 'package:flutter/material.dart';
import 'mainPageNormalStaff.dart';
import 'leaveStatusPage.dart';
import 'leaveStorage.dart';

class ApplyLeavePage extends StatefulWidget {
	const ApplyLeavePage({Key? key}) : super(key: key);

	@override
	State<ApplyLeavePage> createState() => _ApplyLeavePageState();
}

class _ApplyLeavePageState extends State<ApplyLeavePage> {
	final TextEditingController _reasonController = TextEditingController();
	String _period = 'Full Day';
	String _selectedType = 'Annual';
	final List<String> _selectedDates = [];

	final List<String> _types = [
		'Annual',
		'Medical',
		'Emergency',
		'Compassionate',
		'Marriage',
		'Maternity',
		'Mandate',
	];

	@override
	void dispose() {
		_reasonController.dispose();
		super.dispose();
	}

	Future<void> _pickDate() async {
		final DateTime? picked = await showDatePicker(
			context: context,
			initialDate: DateTime.now(),
			firstDate: DateTime(2000),
			lastDate: DateTime(2100),
		);
		if (picked != null) {
			final dateString = '${picked.year}-${picked.month.toString().padLeft(2,'0')}-${picked.day.toString().padLeft(2,'0')}';
			if (!_selectedDates.contains(dateString)) {
				setState(() {
					_selectedDates.add(dateString);
					_selectedDates.sort(); // Keep dates sorted
				});
			}
		}
	}

	@override
	Widget build(BuildContext context) {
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
				child: SingleChildScrollView(
					padding: const EdgeInsets.all(16),
					child: Column(
						crossAxisAlignment: CrossAxisAlignment.start,
						children: [
							const SizedBox(height: 12),
							Container(
								width: double.infinity,
								padding: const EdgeInsets.all(12),
								decoration: BoxDecoration(
									color: Colors.blue.shade900,
									borderRadius: BorderRadius.circular(12),
								),
								child: Center(
									child: Image.asset(
										'assets/logo.png',
										height: 28,
										errorBuilder: (c, e, s) => const SizedBox.shrink(),
									),
								),
							),
							const SizedBox(height: 18),
							const Text('iLeave Form', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
							const SizedBox(height: 6),
							const Text('Please provide the information about your leave', style: TextStyle(color: Colors.white70)),
							const SizedBox(height: 18),

							const Text('Type', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
							const SizedBox(height: 8),
							Wrap(
								spacing: 8,
								runSpacing: 8,
								children: _types.map((t) {
									final bool selected = t == _selectedType;
									return ChoiceChip(
										label: Text(t),
										selected: selected,
										onSelected: (_) => setState(() => _selectedType = t),
										selectedColor: Colors.orange,
										backgroundColor: const Color.fromARGB(105, 0, 0, 0),
										labelStyle: TextStyle(color: selected ? const Color.fromARGB(255, 6, 0, 0) : Colors.white70),
										padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
									);
								}).toList(),
							),
							const SizedBox(height: 18),

							const Text('Date', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
							const SizedBox(height: 8),
							ElevatedButton.icon(
								onPressed: _pickDate,
								icon: const Icon(Icons.calendar_today),
								label: const Text('Add Leave Date'),
								style: ElevatedButton.styleFrom(
									backgroundColor: Colors.white24,
									foregroundColor: Colors.white,
									padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
								),
							),
							if (_selectedDates.isNotEmpty) ...[
								const SizedBox(height: 12),
								Wrap(
									spacing: 8,
									runSpacing: 8,
									children: _selectedDates.map((date) {
										return Chip(
											label: Text(date),
											deleteIcon: const Icon(Icons.close, size: 18),
											onDeleted: () {
												setState(() {
													_selectedDates.remove(date);
												});
											},
											backgroundColor: Colors.orange,
											labelStyle: const TextStyle(color: Colors.white),
										);
									}).toList(),
								),
							],
							const SizedBox(height: 14),

							const Text('Period', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
							const SizedBox(height: 8),
							Container(
								padding: const EdgeInsets.symmetric(horizontal: 12),
								decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(8)),
								child: DropdownButton<String>(
									value: _period,
									dropdownColor: Colors.blueGrey.shade800,
									isExpanded: true,
									underline: const SizedBox.shrink(),
									items: const [
										DropdownMenuItem(value: 'Full Day', child: Text('Full Day')), 
										DropdownMenuItem(value: 'Half Day', child: Text('Half Day')),
										DropdownMenuItem(value: 'Hourly', child: Text('Hourly')),
									],
									onChanged: (v) => setState(() => _period = v ?? _period),
									style: const TextStyle(color: Colors.white),
								),
							),
							const SizedBox(height: 14),

							const Text('Reason', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
							const SizedBox(height: 8),
							TextField(
								controller: _reasonController,
								maxLines: 6,
								decoration: InputDecoration(
									filled: true,
									fillColor: Colors.white24,
									hintText: 'Reason of leave...',
									border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
								),
								style: const TextStyle(color: Colors.white),
							),
							const SizedBox(height: 12),

							Row(
								children: [
									Expanded(
										child: Container(
											padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
											decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(8)),
											child: const Text('Jpg, Png, Pdf files', style: TextStyle(color: Colors.white70)),
										),
									),
									const SizedBox(width: 8),
									ElevatedButton(
										onPressed: () {},
										style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
										child: const Text('Upload'),
									),
								],
							),
							const SizedBox(height: 18),

							SizedBox(
								width: double.infinity,
								child: ElevatedButton(
									onPressed: () {
										if (_selectedDates.isNotEmpty && CurrentUser.user != null) {
											final leave = LeaveApplication(
												staffId: CurrentUser.staffId!,
												name: CurrentUser.user!.name,
												department: CurrentUser.user!.department,
												type: _selectedType,
												dates: List<String>.from(_selectedDates),
												period: _period,
												reason: _reasonController.text,
												status: 'Pending',
												appliedDate: DateTime.now(),
											);
											LeaveStorage.addLeave(leave);

											ScaffoldMessenger.of(context).showSnackBar(
												const SnackBar(
													content: Text('Leave application submitted successfully!'),
													backgroundColor: Colors.green,
												),
											);

											// Clear form
											_selectedDates.clear();
											_reasonController.clear();
											setState(() {
												_selectedType = 'Annual';
												_period = 'Full Day';
											});
										} else if (CurrentUser.user == null) {
											ScaffoldMessenger.of(context).showSnackBar(
												const SnackBar(
													content: Text('Please sign in first.'),
													backgroundColor: Colors.red,
												),
											);
										} else {
											ScaffoldMessenger.of(context).showSnackBar(
												const SnackBar(
													content: Text('Please select at least one date for your leave.'),
													backgroundColor: Colors.red,
												),
											);
										}
									},
									style: ElevatedButton.styleFrom(backgroundColor: Colors.green, padding: const EdgeInsets.symmetric(vertical: 14)),
									child: const Text('Apply Leave', style: TextStyle(fontSize: 16)),
								),
							),
							const SizedBox(height: 60),
						],
					),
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
									Navigator.push(
										context,
										MaterialPageRoute(builder: (context) => const MainPage()),
									);
								},
								child: Column(
									mainAxisSize: MainAxisSize.min,
									children: const [Icon(Icons.home), SizedBox(height: 4), Text('Home')],
								),
							),
							Column(
								mainAxisSize: MainAxisSize.min,
								children: const [Icon(Icons.add_circle_outline), SizedBox(height: 4), Text('Apply leave')],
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
}

