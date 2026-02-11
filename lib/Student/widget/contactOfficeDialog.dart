import 'package:flutter/material.dart';

// void showMessageDialog({
//   required BuildContext context,
//   required Function(String message) onSubmit, // Only returns the message now
// }) {
//   final TextEditingController msgController = TextEditingController();

//   showGeneralDialog(
//     context: context,
//     barrierDismissible: true,
//     barrierLabel: "Dismiss",
//     barrierColor: Colors.black54,
//     transitionDuration: const Duration(milliseconds: 400),
    
//     // Fade Transition
//     transitionBuilder: (context, animation, secondaryAnimation, child) {
//       return FadeTransition(
//         opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
//         child: child,
//       );
//     },

//     pageBuilder: (context, animation, secondaryAnimation) {
//       return Center(
//         child: Container(
//           width: MediaQuery.of(context).size.width * 0.85,
//           padding: const EdgeInsets.all(24),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(16),
//             boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 10)],
//           ),
//           child: Material(
//             color: Colors.transparent,
//             child: Column(
//               mainAxisSize: MainAxisSize.min, // Shrinks to fit content
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Header
//                 Row(
//                   children: const [
//                     Icon(Icons.chat_bubble_outline, color: Colors.blueAccent),
//                     SizedBox(width: 10),
//                     Text("Contact Office", 
//                         style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
//                   ],
//                 ),
//                 const SizedBox(height: 20),
                
//                 // Message Input Only
//                 TextField(
//                   controller: msgController,
//                   maxLines: 5, // Taller box since it's the only field
//                   decoration: InputDecoration(
//                     hintText: "Type your message here...",
//                     filled: true,
//                     fillColor: Colors.grey[100],
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                       borderSide: BorderSide.none,
//                     ),
//                     contentPadding: const EdgeInsets.all(16),
//                   ),
//                 ),
                
//                 const SizedBox(height: 20),

//                 // Action Buttons
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.end,
//                   children: [
//                     TextButton(
//                       onPressed: () => Navigator.pop(context),
//                       child: const Text("Cancel", style: TextStyle(color: Colors.grey)),
//                     ),
//                     const SizedBox(width: 8),
//                     ElevatedButton(
//                       onPressed: () {
//                         if (msgController.text.trim().isNotEmpty) {
//                           // Pass just the message back
//                           onSubmit(msgController.text); 
//                           Navigator.pop(context);
//                         }
//                       },
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.blueAccent,
//                         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//                       ),
//                       child: const Text("Send Message", style: TextStyle(color: Colors.white)),
//                     ),
//                   ],
//                 )
//               ],
//             ),
//           ),
//         ),
//       );
//     },
//   );
// }
// void showMessageDialog({
//   required BuildContext context,
//   required Function(String message) onSubmit,
// }) {

  