import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart'; // ✅ Image Picker
import 'dart:io';

class ChatBotScreen extends StatefulWidget {
  const ChatBotScreen({super.key});

  @override
  State<ChatBotScreen> createState() => _ChatBotScreenState();
}

class _ChatBotScreenState extends State<ChatBotScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController(); // ✅ ScrollController

  final List<Map<String, dynamic>> _messages = [
    {"isUser": false, "message": "Hello! 👋 How can I help you today?"},
  ];

  void _sendMessage() {
    if (_controller.text.trim().isEmpty) return;

    setState(() {
      _messages.add({"isUser": true, "message": _controller.text.trim()});
    });
    _controller.clear();
    _scrollToBottom();

    // Fake bot reply
    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        _messages.add({"isUser": false, "message": "Got it! ✅"});
      });
      _scrollToBottom();
    });
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> _pickImage() async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? pickedFile = await picker.pickImage(source: ImageSource.gallery);

      if (pickedFile != null) {
        setState(() {
          _messages.add({
            "isUser": true,
            "message": "[Image]",
            "image": File(pickedFile.path),
          });
        });
        _scrollToBottom();
      }
    } catch (e) {
      print("Image pick error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8C8DC).withAlpha(200).withOpacity(.5),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8),
            child: Row(
              children: [
                InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Icon(Icons.arrow_back,
                      color: Colors.pink,
                      size: 22.sp,
                      weight: 1), // updated Icon
                ),
                SizedBox(width: 20),
                Text(
                  "SheBot",
                  style: TextStyle(
                      fontSize: 22.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.black),
                ),
              ],
            ),
          ),
          Divider(
            color: Colors.pinkAccent,
            thickness: 2,
          ),
          // 📜 Messages List
          Expanded(
            child: ListView.builder(
              controller: _scrollController, // ✅ Attach ScrollController
              padding: EdgeInsets.all(12.w),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                final isUser = msg["isUser"] as bool;
                final File? imageFile = msg["image"];

                return Align(
                  alignment:
                  isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: 0.75.sw, // responsive bubble width
                    ),
                    child: Container(
                      margin: EdgeInsets.symmetric(vertical: 5.h),
                      padding: EdgeInsets.symmetric(
                          horizontal: 14.w, vertical: 10.h),
                      decoration: BoxDecoration(
                        color: isUser ? Colors.pink[200] : Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(16.r),
                          topRight: Radius.circular(16.r),
                          bottomLeft:
                          isUser ? Radius.circular(16.r) : Radius.circular(0),
                          bottomRight:
                          isUser ? Radius.circular(0) : Radius.circular(16.r),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 4.r,
                            offset: Offset(2.w, 2.h),
                          )
                        ],
                      ),
                      child: imageFile != null
                          ? Image.file(imageFile)
                          : Text(
                        msg["message"],
                        style: TextStyle(fontSize: 16.sp),
                        softWrap: true,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // ✏️ Input Field + Upload + Send
          SafeArea(
            child: Padding(
              padding:  EdgeInsets.only(left: 12.w,right: 12.w,bottom: 10.h),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w,vertical: 4.h),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(color: Colors.pinkAccent, width: 1.w),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 4.r,
                      offset: Offset(0, -2.h),
                    )
                  ],
                ),
                child: Row(
                  children: [
                    // 📷 Upload Button
                    IconButton(
                      icon: Icon(Icons.photo, color: Colors.pink, size: 24.sp),
                      onPressed: _pickImage, // ✅ Open Image Picker
                    ),

                    // 🔤 Text Field
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: TextField(
                          controller: _controller,
                          minLines: 1,
                          maxLines: 5,
                          style: TextStyle(fontSize: 15.sp),
                          decoration: InputDecoration(
                            hintText: "Type a message...",
                            hintStyle: TextStyle(fontSize: 14.sp),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ),

                    // 📩 Send Button
                    IconButton(
                      icon: Icon(Icons.send, color: Colors.pink, size: 24.sp),
                      onPressed: _sendMessage,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
