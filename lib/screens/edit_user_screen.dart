import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_profile_provider.dart';

class EditUserScreen extends StatefulWidget {
  static const routeName = '/edit-user';
  const EditUserScreen({super.key});

  @override
  State<EditUserScreen> createState() => _EditUserScreenState();
}

class _EditUserScreenState extends State<EditUserScreen> {
  final _formKey = GlobalKey<FormState>();
  late String _editedUserName;
  bool _isInit = true;

  // ใช้ TextEditingController เพื่อควบคุมค่าใน TextFormField
  final TextEditingController _nameController = TextEditingController();

  @override
  void didChangeDependencies() {
    if (_isInit) {
      _editedUserName = Provider.of<UserProfileProvider>(
        context,
        listen: false,
      ).username;

      // ตั้งค่าเริ่มต้นให้ controller
      _nameController.text = _editedUserName;
    }
    _isInit = false;
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    // คืนทรัพยากร controller เมื่อวิดเจ็ตถูกทำลาย
    _nameController.dispose();
    super.dispose();
  }

  void _saveForm() {
    final isValid = _formKey.currentState!.validate();
    if (!isValid) {
      return;
    }
    _formKey.currentState!.save();

    // ใช้ context.read เพื่อเรียกเมธอดจาก Provider
    context.read<UserProfileProvider>().changeUsername(_editedUserName);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('แก้ไขชื่อโปรไฟล์'),
        actions: [
          IconButton(icon: const Icon(Icons.save), onPressed: _saveForm),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: <Widget>[
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'ชื่อผู้ใช้'),
                textInputAction: TextInputAction.next,
                validator: (value) {
                  if (value!.isEmpty) return 'กรุณาป้อนชื่อผู้ใช้';
                  return null;
                },
                onSaved: (value) {
                  _editedUserName = value!;
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
