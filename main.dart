// // // import 'package:flutter/material.dart';
// // // import 'api_service.dart';

// // // void main() {
// // //   runApp(const MyApp());
// // // }

// // // class MyApp extends StatelessWidget {
// // //   const MyApp({super.key});

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return MaterialApp(
// // //       title: 'Django CRUD',
// // //       theme: ThemeData(primarySwatch: Colors.teal),
// // //       home: const ItemsScreen(),
// // //     );
// // //   }
// // // }

// // // class ItemsScreen extends StatefulWidget {
// // //   const ItemsScreen({super.key});

// // //   @override
// // //   State<ItemsScreen> createState() => _ItemsScreenState();
// // // }

// // // class _ItemsScreenState extends State<ItemsScreen> {
// // //   List<dynamic> items = [];
// // //   bool isLoading = true;

// // //   @override
// // //   void initState() {
// // //     super.initState();
// // //     refreshItems();
// // //   }

// // //   void refreshItems() async {
// // //     setState(() => isLoading = true);
// // //     try {
// // //       final data = await ApiService.getItems();
// // //       setState(() {
// // //         items = data;
// // //         isLoading = false;
// // //       });
// // //     } catch (e) {
// // //       setState(() => isLoading = false);
// // //       ScaffoldMessenger.of(context).showSnackBar(
// // //         SnackBar(content: Text('Error: $e')),
// // //       );
// // //     }
// // //   }

// // //   void showItemForm({Map<String, dynamic>? existingItem}) {
// // //     final nameController = TextEditingController(text: existingItem?['name'] ?? '');
// // //     final descController = TextEditingController(text: existingItem?['description'] ?? '');
// // //     final priceController = TextEditingController(
// // //         text: existingItem != null ? existingItem['price'].toString() : '');

// // //     showDialog(
// // //       context: context,
// // //       builder: (context) {
// // //         return AlertDialog(
// // //           title: Text(existingItem == null ? 'Add Item' : 'Edit Item'),
// // //           content: Column(
// // //             mainAxisSize: MainAxisSize.min,
// // //             children: [
// // //               TextField(
// // //                 controller: nameController,
// // //                 decoration: const InputDecoration(labelText: 'Name'),
// // //               ),
// // //               TextField(
// // //                 controller: descController,
// // //                 decoration: const InputDecoration(labelText: 'Description'),
// // //               ),
// // //               TextField(
// // //                 controller: priceController,
// // //                 decoration: const InputDecoration(labelText: 'Price'),
// // //                 keyboardType: TextInputType.number,
// // //               ),
// // //             ],
// // //           ),
// // //           actions: [
// // //             TextButton(
// // //               onPressed: () => Navigator.pop(context),
// // //               child: const Text('Cancel'),
// // //             ),
// // //             ElevatedButton(
// // //               onPressed: () async {
// // //                 final name = nameController.text.trim();
// // //                 final desc = descController.text.trim();
// // //                 final price = double.tryParse(priceController.text) ?? 0.0;

// // //                 if (name.isEmpty) return;

// // //                 try {
// // //                   if (existingItem == null) {
// // //                     await ApiService.createItem(name, desc, price);
// // //                   } else {
// // //                     await ApiService.updateItem(existingItem['id'], name, desc, price);
// // //                   }
// // //                   Navigator.pop(context);
// // //                   refreshItems();
// // //                 } catch (e) {
// // //                   ScaffoldMessenger.of(context).showSnackBar(
// // //                     SnackBar(content: Text('Error: $e')),
// // //                   );
// // //                 }
// // //               },
// // //               child: const Text('Save'),
// // //             ),
// // //           ],
// // //         );
// // //       },
// // //     );
// // //   }

// // //   void confirmDelete(int id) {
// // //     showDialog(
// // //       context: context,
// // //       builder: (context) {
// // //         return AlertDialog(
// // //           title: const Text('Delete Item?'),
// // //           content: const Text('This cannot be undone.'),
// // //           actions: [
// // //             TextButton(
// // //               onPressed: () => Navigator.pop(context),
// // //               child: const Text('Cancel'),
// // //             ),
// // //             ElevatedButton(
// // //               style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
// // //               onPressed: () async {
// // //                 try {
// // //                   await ApiService.deleteItem(id);
// // //                   Navigator.pop(context);
// // //                   refreshItems();
// // //                 } catch (e) {
// // //                   Navigator.pop(context);
// // //                   ScaffoldMessenger.of(context).showSnackBar(
// // //                     SnackBar(content: Text('Error: $e')),
// // //                   );
// // //                 }
// // //               },
// // //               child: const Text('Delete'),
// // //             ),
// // //           ],
// // //         );
// // //       },
// // //     );
// // //   }

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Scaffold(
// // //       appBar: AppBar(
// // //         title: const Text('Items (Django API)'),
// // //         actions: [
// // //           IconButton(icon: const Icon(Icons.refresh), onPressed: refreshItems),
// // //         ],
// // //       ),
// // //       body: isLoading
// // //           ? const Center(child: CircularProgressIndicator())
// // //           : items.isEmpty
// // //               ? const Center(child: Text('No items yet. Tap + to add one.'))
// // //               : ListView.builder(
// // //                   itemCount: items.length,
// // //                   itemBuilder: (context, index) {
// // //                     final item = items[index];
// // //                     return Card(
// // //                       margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
// // //                       child: ListTile(
// // //                         title: Text(item['name']),
// // //                         subtitle: Text('${item['description']}\n₹${item['price']}'),
// // //                         isThreeLine: true,
// // //                         onTap: () => showItemForm(existingItem: item),
// // //                         trailing: IconButton(
// // //                           icon: const Icon(Icons.delete, color: Colors.red),
// // //                           onPressed: () => confirmDelete(item['id']),
// // //                         ),
// // //                       ),
// // //                     );
// // //                   },
// // //                 ),
// // //       floatingActionButton: FloatingActionButton(
// // //         onPressed: () => showItemForm(),
// // //         child: const Icon(Icons.add),
// // //       ),
// // //     );
// // //   }
// // // }
// // import 'package:flutter/material.dart';
// // import 'api_service.dart';

// // void main() {
// //   runApp(const MyApp());
// // }

// // class MyApp extends StatelessWidget {
// //   const MyApp({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(
// //       title: 'Django CRUD',
// //       theme: ThemeData(primarySwatch: Colors.teal),
// //       home: const ItemsScreen(),
// //     );
// //   }
// // }

// // class ItemsScreen extends StatefulWidget {
// //   const ItemsScreen({super.key});

// //   @override
// //   State<ItemsScreen> createState() => _ItemsScreenState();
// // }

// // class _ItemsScreenState extends State<ItemsScreen> {
// //   List<dynamic> items = [];
// //   bool isLoading = true;

// //   @override
// //   void initState() {
// //     super.initState();
// //     refreshItems();
// //   }

// //   void refreshItems() async {
// //     setState(() => isLoading = true);
// //     try {
// //       final data = await ApiService.getItems();
// //       setState(() {
// //         items = data;
// //         isLoading = false;
// //       });
// //     } catch (e) {
// //       setState(() => isLoading = false);
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         SnackBar(content: Text('Error: $e')),
// //       );
// //     }
// //   }

// //   void showItemForm({Map<String, dynamic>? existingItem}) {
// //     final nameController = TextEditingController(text: existingItem?['name'] ?? '');
// //     final descController = TextEditingController(text: existingItem?['description'] ?? '');
// //     final priceController = TextEditingController(
// //         text: existingItem != null ? existingItem['price'].toString() : '');

// //     showDialog(
// //       context: context,
// //       builder: (context) {
// //         return AlertDialog(
// //           title: Text(existingItem == null ? 'Add Item' : 'Edit Item'),
// //           content: Column(
// //             mainAxisSize: MainAxisSize.min,
// //             children: [
// //               TextField(
// //                 controller: nameController,
// //                 decoration: const InputDecoration(labelText: 'Name'),
// //               ),
// //               TextField(
// //                 controller: descController,
// //                 decoration: const InputDecoration(labelText: 'Description'),
// //               ),
// //               TextField(
// //                 controller: priceController,
// //                 decoration: const InputDecoration(labelText: 'Price'),
// //                 keyboardType: TextInputType.number,
// //               ),
// //             ],
// //           ),
// //           actions: [
// //             TextButton(
// //               onPressed: () => Navigator.pop(context),
// //               child: const Text('Cancel'),
// //             ),
// //             ElevatedButton(
// //               onPressed: () async {
// //                 final name = nameController.text.trim();
// //                 final desc = descController.text.trim();
// //                 final price = double.tryParse(priceController.text) ?? 0.0;

// //                 if (name.isEmpty) return;

// //                 try {
// //                   if (existingItem == null) {
// //                     await ApiService.createItem(name, desc, price);
// //                   } else {
// //                     await ApiService.updateItem(existingItem['id'], name, desc, price);
// //                   }
// //                   Navigator.pop(context);
// //                   refreshItems();
// //                 } catch (e) {
// //                   ScaffoldMessenger.of(context).showSnackBar(
// //                     SnackBar(content: Text('Error: $e')),
// //                   );
// //                 }
// //               },
// //               child: const Text('Save'),
// //             ),
// //           ],
// //         );
// //       },
// //     );
// //   }

// //   void confirmDelete(int id) {
// //     showDialog(
// //       context: context,
// //       builder: (context) {
// //         return AlertDialog(
// //           title: const Text('Delete Item?'),
// //           content: const Text('This cannot be undone.'),
// //           actions: [
// //             TextButton(
// //               onPressed: () => Navigator.pop(context),
// //               child: const Text('Cancel'),
// //             ),
// //             ElevatedButton(
// //               style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
// //               onPressed: () async {
// //                 try {
// //                   await ApiService.deleteItem(id);
// //                   Navigator.pop(context);
// //                   refreshItems();
// //                 } catch (e) {
// //                   Navigator.pop(context);
// //                   ScaffoldMessenger.of(context).showSnackBar(
// //                     SnackBar(content: Text('Error: $e')),
// //                   );
// //                 }
// //               },
// //               child: const Text('Delete'),
// //             ),
// //           ],
// //         );
// //       },
// //     );
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text('Items (Django API)'),
// //         actions: [
// //           IconButton(icon: const Icon(Icons.refresh), onPressed: refreshItems),
// //         ],
// //       ),
// //       body: isLoading
// //           ? const Center(child: CircularProgressIndicator())
// //           : items.isEmpty
// //               ? const Center(child: Text('No items yet. Tap + to add one.'))
// //               : ListView.builder(
// //                   itemCount: items.length,
// //                   itemBuilder: (context, index) {
// //                     final item = items[index];
// //                     return Card(
// //                       margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
// //                       child: ListTile(
// //                         title: Text(item['name']),
// //                         subtitle: Text('${item['description']}\n₹${item['price']}'),
// //                         isThreeLine: true,
// //                         onTap: () => showItemForm(existingItem: item),
// //                         trailing: IconButton(
// //                           icon: const Icon(Icons.delete, color: Colors.red),
// //                           onPressed: () => confirmDelete(item['id']),
// //                         ),
// //                       ),
// //                     );
// //                   },
// //                 ),
// //       floatingActionButton: FloatingActionButton(
// //         onPressed: () => showItemForm(),
// //         child: const Icon(Icons.add),
// //       ),
// //     );
// //   }
// // }


// // // ... (rest of your ItemsScreen code unchanged)

// import 'package:flutter/material.dart';
// import 'api_service.dart';
// import 'student_model.dart';

// void main() {
//   runApp(const StudentApp());
// }

// class StudentApp extends StatelessWidget {
//   const StudentApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     const seedColor = Color(0xFF3B5BDB);
//     return MaterialApp(
//       title: 'Student Registration',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: seedColor),
//         useMaterial3: true,
//         scaffoldBackgroundColor: const Color(0xFFF4F6FB),
//         appBarTheme: const AppBarTheme(
//           backgroundColor: seedColor,
//           foregroundColor: Colors.white,
//           elevation: 0,
//           centerTitle: true,
//         ),
//         cardTheme: CardThemeData(
//           elevation: 2,
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//           margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//         ),
//         inputDecorationTheme: InputDecorationTheme(
//           filled: true,
//           fillColor: Colors.white,
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(12),
//             borderSide: BorderSide.none,
//           ),
//           contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//         ),
//         elevatedButtonTheme: ElevatedButtonThemeData(
//           style: ElevatedButton.styleFrom(
//             backgroundColor: seedColor,
//             foregroundColor: Colors.white,
//             padding: const EdgeInsets.symmetric(vertical: 14),
//             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//           ),
//         ),
//       ),
//       home: const StudentListScreen(),
//     );
//   }
// }

// // ---------------------------------------------------------------------------
// // LIST SCREEN
// // ---------------------------------------------------------------------------
// class StudentListScreen extends StatefulWidget {
//   const StudentListScreen({super.key});

//   @override
//   State<StudentListScreen> createState() => _StudentListScreenState();
// }

// class _StudentListScreenState extends State<StudentListScreen> {
//   final ApiService _apiService = ApiService();
//   late Future<List<Student>> _studentsFuture;
//   String _searchQuery = '';

//   @override
//   void initState() {
//     super.initState();
//     _loadStudents();
//   }

//   void _loadStudents() {
//     setState(() {
//       _studentsFuture = _apiService.getStudents();
//     });
//   }

//   Future<void> _confirmDelete(Student student) async {
//     final confirmed = await showDialog<bool>(
//       context: context,
//       builder: (ctx) => AlertDialog(
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//         title: const Text('Remove Student'),
//         content: Text('Are you sure you want to delete ${student.fullName}?'),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(ctx, false),
//             child: const Text('Cancel'),
//           ),
//           FilledButton(
//             style: FilledButton.styleFrom(backgroundColor: Colors.red),
//             onPressed: () => Navigator.pop(ctx, true),
//             child: const Text('Delete'),
//           ),
//         ],
//       ),
//     );

//     if (confirmed == true && student.id != null) {
//       try {
//         await _apiService.deleteStudent(student.id!);
//         _loadStudents();
//         if (mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text('${student.fullName} deleted')),
//           );
//         }
//       } catch (e) {
//         if (mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text('Error: $e')),
//           );
//         }
//       }
//     }
//   }

//   Color _courseColor(String course) {
//     switch (course) {
//       case 'CSE':
//         return const Color(0xFF3B5BDB);
//       case 'ECE':
//         return const Color(0xFF12B886);
//       case 'MECH':
//         return const Color(0xFFF59F00);
//       case 'CIVIL':
//         return const Color(0xFFE64980);
//       case 'IT':
//         return const Color(0xFF7048E8);
//       default:
//         return Colors.grey;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(Icons.school_rounded),
//             SizedBox(width: 8),
//             Text('Student Registration'),
//           ],
//         ),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.refresh_rounded),
//             onPressed: _loadStudents,
//             tooltip: 'Refresh',
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
//             child: TextField(
//               decoration: InputDecoration(
//                 hintText: 'Search by name, email or phone...',
//                 prefixIcon: const Icon(Icons.search_rounded),
//                 fillColor: Colors.white,
//               ),
//               onChanged: (value) => setState(() => _searchQuery = value.toLowerCase()),
//             ),
//           ),
//           Expanded(
//             child: RefreshIndicator(
//               onRefresh: () async => _loadStudents(),
//               child: FutureBuilder<List<Student>>(
//                 future: _studentsFuture,
//                 builder: (context, snapshot) {
//                   if (snapshot.connectionState == ConnectionState.waiting) {
//                     return const Center(child: CircularProgressIndicator());
//                   }
//                   if (snapshot.hasError) {
//                     return Center(
//                       child: Padding(
//                         padding: const EdgeInsets.all(24),
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             const Icon(Icons.cloud_off_rounded, size: 56, color: Colors.grey),
//                             const SizedBox(height: 12),
//                             Text(
//                               'Could not reach the API.\n${snapshot.error}',
//                               textAlign: TextAlign.center,
//                               style: const TextStyle(color: Colors.grey),
//                             ),
//                             const SizedBox(height: 16),
//                             ElevatedButton.icon(
//                               onPressed: _loadStudents,
//                               icon: const Icon(Icons.refresh_rounded),
//                               label: const Text('Retry'),
//                             ),
//                           ],
//                         ),
//                       ),
//                     );
//                   }

//                   final students = (snapshot.data ?? [])
//                       .where((s) =>
//                           s.fullName.toLowerCase().contains(_searchQuery) ||
//                           s.email.toLowerCase().contains(_searchQuery) ||
//                           s.phone.contains(_searchQuery))
//                       .toList();

//                   if (students.isEmpty) {
//                     return Center(
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Icon(Icons.person_search_rounded, size: 56, color: Colors.grey.shade400),
//                           const SizedBox(height: 12),
//                           const Text('No students found', style: TextStyle(color: Colors.grey)),
//                         ],
//                       ),
//                     );
//                   }

//                   return ListView.builder(
//                     padding: const EdgeInsets.only(bottom: 80),
//                     itemCount: students.length,
//                     itemBuilder: (context, index) {
//                       final student = students[index];
//                       return Card(
//                         child: ListTile(
//                           contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                           leading: CircleAvatar(
//                             radius: 24,
//                             backgroundColor: _courseColor(student.course).withOpacity(0.15),
//                             child: Text(
//                               student.firstName.isNotEmpty ? student.firstName[0].toUpperCase() : '?',
//                               style: TextStyle(
//                                 color: _courseColor(student.course),
//                                 fontWeight: FontWeight.bold,
//                                 fontSize: 18,
//                               ),
//                             ),
//                           ),
//                           title: Text(
//                             student.fullName,
//                             style: const TextStyle(fontWeight: FontWeight.w600),
//                           ),
//                           subtitle: Padding(
//                             padding: const EdgeInsets.only(top: 4),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Row(
//                                   children: [
//                                     const Icon(Icons.email_outlined, size: 14, color: Colors.grey),
//                                     const SizedBox(width: 4),
//                                     Expanded(child: Text(student.email, overflow: TextOverflow.ellipsis)),
//                                   ],
//                                 ),
//                                 const SizedBox(height: 2),
//                                 Row(
//                                   children: [
//                                     const Icon(Icons.phone_outlined, size: 14, color: Colors.grey),
//                                     const SizedBox(width: 4),
//                                     Text(student.phone),
//                                   ],
//                                 ),
//                                 const SizedBox(height: 6),
//                                 Container(
//                                   padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
//                                   decoration: BoxDecoration(
//                                     color: _courseColor(student.course).withOpacity(0.12),
//                                     borderRadius: BorderRadius.circular(8),
//                                   ),
//                                   child: Text(
//                                     kCourseNames[student.course] ?? student.course,
//                                     style: TextStyle(
//                                       color: _courseColor(student.course),
//                                       fontSize: 12,
//                                       fontWeight: FontWeight.w600,
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           isThreeLine: true,
//                           trailing: PopupMenuButton<String>(
//                             icon: const Icon(Icons.more_vert_rounded),
//                             onSelected: (value) async {
//                               if (value == 'edit') {
//                                 await Navigator.push(
//                                   context,
//                                   MaterialPageRoute(
//                                     builder: (_) => StudentFormScreen(student: student),
//                                   ),
//                                 );
//                                 _loadStudents();
//                               } else if (value == 'delete') {
//                                 _confirmDelete(student);
//                               }
//                             },
//                             itemBuilder: (context) => [
//                               const PopupMenuItem(
//                                 value: 'edit',
//                                 child: Row(
//                                   children: [
//                                     Icon(Icons.edit_outlined, size: 18),
//                                     SizedBox(width: 8),
//                                     Text('Edit'),
//                                   ],
//                                 ),
//                               ),
//                               const PopupMenuItem(
//                                 value: 'delete',
//                                 child: Row(
//                                   children: [
//                                     Icon(Icons.delete_outline_rounded, size: 18, color: Colors.red),
//                                     SizedBox(width: 8),
//                                     Text('Delete', style: TextStyle(color: Colors.red)),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       );
//                     },
//                   );
//                 },
//               ),
//             ),
//           ),
//         ],
//       ),
//       floatingActionButton: FloatingActionButton.extended(
//         icon: const Icon(Icons.person_add_alt_1_rounded),
//         label: const Text('Add Student'),
//         onPressed: () async {
//           await Navigator.push(
//             context,
//             MaterialPageRoute(builder: (_) => const StudentFormScreen()),
//           );
//           _loadStudents();
//         },
//       ),
//     );
//   }
// }

// // ---------------------------------------------------------------------------
// // ADD / EDIT FORM SCREEN
// // ---------------------------------------------------------------------------
// class StudentFormScreen extends StatefulWidget {
//   final Student? student; // null => create mode, non-null => edit mode

//   const StudentFormScreen({super.key, this.student});

//   @override
//   State<StudentFormScreen> createState() => _StudentFormScreenState();
// }

// class _StudentFormScreenState extends State<StudentFormScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final ApiService _apiService = ApiService();

//   late TextEditingController _firstNameCtrl;
//   late TextEditingController _lastNameCtrl;
//   late TextEditingController _emailCtrl;
//   late TextEditingController _phoneCtrl;
//   late TextEditingController _dobCtrl;
//   late TextEditingController _addressCtrl;

//   String _gender = 'M';
//   String _course = 'CSE';
//   bool _isActive = true;
//   bool _saving = false;

//   bool get _isEditMode => widget.student != null;

//   @override
//   void initState() {
//     super.initState();
//     final s = widget.student;
//     _firstNameCtrl = TextEditingController(text: s?.firstName ?? '');
//     _lastNameCtrl = TextEditingController(text: s?.lastName ?? '');
//     _emailCtrl = TextEditingController(text: s?.email ?? '');
//     _phoneCtrl = TextEditingController(text: s?.phone ?? '');
//     _dobCtrl = TextEditingController(text: s?.dateOfBirth ?? '');
//     _addressCtrl = TextEditingController(text: s?.address ?? '');
//     _gender = s?.gender ?? 'M';
//     _course = s?.course ?? 'CSE';
//     _isActive = s?.isActive ?? true;
//   }

//   @override
//   void dispose() {
//     _firstNameCtrl.dispose();
//     _lastNameCtrl.dispose();
//     _emailCtrl.dispose();
//     _phoneCtrl.dispose();
//     _dobCtrl.dispose();
//     _addressCtrl.dispose();
//     super.dispose();
//   }

//   Future<void> _pickDate() async {
//     final now = DateTime.now();
//     final picked = await showDatePicker(
//       context: context,
//       initialDate: DateTime(now.year - 18),
//       firstDate: DateTime(1970),
//       lastDate: now,
//     );
//     if (picked != null) {
//       _dobCtrl.text =
//           '${picked.year.toString().padLeft(4, '0')}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
//     }
//   }

//   Future<void> _submit() async {
//     if (!_formKey.currentState!.validate()) return;

//     setState(() => _saving = true);

//     final student = Student(
//       id: widget.student?.id,
//       firstName: _firstNameCtrl.text.trim(),
//       lastName: _lastNameCtrl.text.trim(),
//       email: _emailCtrl.text.trim(),
//       phone: _phoneCtrl.text.trim(),
//       dateOfBirth: _dobCtrl.text.trim(),
//       gender: _gender,
//       course: _course,
//       address: _addressCtrl.text.trim(),
//       isActive: _isActive,
//     );

//     try {
//       if (_isEditMode) {
//         await _apiService.updateStudent(widget.student!.id!, student);
//       } else {
//         await _apiService.createStudent(student);
//       }
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text(_isEditMode ? 'Student updated' : 'Student registered')),
//         );
//         Navigator.pop(context);
//       }
//     } catch (e) {
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
//       }
//     } finally {
//       if (mounted) setState(() => _saving = false);
//     }
//   }

//   InputDecoration _decoration(String label, IconData icon) {
//     return InputDecoration(label: Text(label), prefixIcon: Icon(icon));
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(_isEditMode ? 'Edit Student' : 'Register Student'),
//       ),
//       body: Form(
//         key: _formKey,
//         child: ListView(
//           padding: const EdgeInsets.all(16),
//           children: [
//             Row(
//               children: [
//                 Expanded(
//                   child: TextFormField(
//                     controller: _firstNameCtrl,
//                     decoration: _decoration('First Name', Icons.person_outline_rounded),
//                     validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
//                   ),
//                 ),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: TextFormField(
//                     controller: _lastNameCtrl,
//                     decoration: _decoration('Last Name', Icons.person_outline_rounded),
//                     validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 14),
//             TextFormField(
//               controller: _emailCtrl,
//               keyboardType: TextInputType.emailAddress,
//               decoration: _decoration('Email Address', Icons.email_outlined),
//               validator: (v) {
//                 if (v == null || v.trim().isEmpty) return 'Required';
//                 if (!v.contains('@')) return 'Enter a valid email';
//                 return null;
//               },
//             ),
//             const SizedBox(height: 14),
//             TextFormField(
//               controller: _phoneCtrl,
//               keyboardType: TextInputType.phone,
//               decoration: _decoration('Phone Number', Icons.phone_outlined),
//               validator: (v) => (v == null || v.trim().length < 10) ? 'Enter a valid phone' : null,
//             ),
//             const SizedBox(height: 14),
//             TextFormField(
//               controller: _dobCtrl,
//               readOnly: true,
//               onTap: _pickDate,
//               decoration: _decoration('Date of Birth', Icons.cake_outlined),
//               validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
//             ),
//             const SizedBox(height: 14),
//             DropdownButtonFormField<String>(
//               value: _gender,
//               decoration: _decoration('Gender', Icons.wc_rounded),
//               items: kGenderNames.entries
//                   .map((e) => DropdownMenuItem(value: e.key, child: Text(e.value)))
//                   .toList(),
//               onChanged: (v) => setState(() => _gender = v!),
//             ),
//             const SizedBox(height: 14),
//             DropdownButtonFormField<String>(
//               value: _course,
//               decoration: _decoration('Course', Icons.menu_book_rounded),
//               items: kCourses
//                   .map((c) => DropdownMenuItem(value: c, child: Text(kCourseNames[c]!)))
//                   .toList(),
//               onChanged: (v) => setState(() => _course = v!),
//             ),
//             const SizedBox(height: 14),
//             TextFormField(
//               controller: _addressCtrl,
//               maxLines: 2,
//               decoration: _decoration('Address', Icons.home_outlined),
//             ),
//             const SizedBox(height: 8),
//             SwitchListTile(
//               value: _isActive,
//               onChanged: (v) => setState(() => _isActive = v),
//               title: const Text('Active Student'),
//               secondary: const Icon(Icons.verified_user_outlined),
//               contentPadding: EdgeInsets.zero,
//             ),
//             const SizedBox(height: 20),
//             ElevatedButton.icon(
//               onPressed: _saving ? null : _submit,
//               icon: _saving
//                   ? const SizedBox(
//                       width: 18,
//                       height: 18,
//                       child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
//                     )
//                   : Icon(_isEditMode ? Icons.save_rounded : Icons.check_circle_outline_rounded),
//               label: Text(_isEditMode ? 'Update Student' : 'Register Student'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// main.dart
import 'package:flutter/material.dart';
import 'api_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hotels App',
      home: const HotelsScreen(),
    );
  }
}

class HotelsScreen extends StatefulWidget {
  const HotelsScreen({super.key});

  @override
  State<HotelsScreen> createState() => _HotelsScreenState();
}

class _HotelsScreenState extends State<HotelsScreen> {
  List<dynamic> hotels = [];

  final nameController = TextEditingController();
  final addressController = TextEditingController();
  final priceController = TextEditingController();

  int? editingId; // null = adding new, not null = editing that hotel's id

  @override
  void initState() {
    super.initState();
    loadHotels();
  }

  void loadHotels() async {
    hotels = await ApiService.getHotels();
    setState(() {});
  }

  void saveHotel() async {
    final name = nameController.text;
    final address = addressController.text;
    final price = double.tryParse(priceController.text) ?? 0.0;

    if (editingId == null) {
      await ApiService.createHotel(name, address, price);
    } else {
      await ApiService.updateHotel(editingId!, name, address, price);
    }

    clearForm();
    loadHotels();
  }

  void deleteHotel(int id) async {
    await ApiService.deleteHotel(id);
    loadHotels();
  }

  void loadHotelIntoForm(dynamic hotel) {
    nameController.text = hotel['name'] ?? '';
    addressController.text = hotel['address'] ?? '';
    priceController.text = hotel['price'].toString();
    editingId = hotel['id'];
    setState(() {});
  }

  void clearForm() {
    nameController.clear();
    addressController.clear();
    priceController.clear();
    editingId = null;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hotels')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Name'),
            ),
            TextField(
              controller: addressController,
              decoration: const InputDecoration(labelText: 'Address'),
            ),
            TextField(
              controller: priceController,
              decoration: const InputDecoration(labelText: 'Price'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: saveHotel,
                    child: Text(editingId == null ? 'Add Hotel' : 'Update Hotel'),
                  ),
                ),
                if (editingId != null) ...[
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: clearForm,
                    child: const Text('Cancel'),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: hotels.length,
                itemBuilder: (context, index) {
                  final hotel = hotels[index];
                  return ListTile(
                    title: Text(hotel['name'] ?? ''),
                    subtitle: Text('${hotel['address'] ?? ''} - ₹${hotel['price']}'),
                    onTap: () => loadHotelIntoForm(hotel),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () => deleteHotel(hotel['id']),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}