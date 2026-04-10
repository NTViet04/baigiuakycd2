import 'package:flutter/material.dart';
import '../models/task.dart'; // Đảm bảo đường dẫn này đúng với project của bạn

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final titleController = TextEditingController();
  final timeController = TextEditingController();
  final locationController = TextEditingController();

  bool remind = false;
  String remindType = 'Chuông báo'; // Giá trị mặc định
  final List<String> options = ['Chuông báo', 'Email', 'Cả hai'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Thêm công việc')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView( // Giúp cuộn màn hình nếu bàn phím hiện lên
          child: Column(
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(labelText: 'Tên công việc'),
              ),
              TextField(
                controller: timeController,
                decoration: const InputDecoration(labelText: 'Thời gian'),
              ),
              TextField(
                controller: locationController,
                decoration: const InputDecoration(labelText: 'Địa điểm'),
              ),

              const SizedBox(height: 10),

              SwitchListTile(
                title: const Text('Nhắc việc'),
                value: remind,
                onChanged: (value) {
                  setState(() {
                    remind = value;
                  });
                },
              ),

              // PHẦN CHÈN MỚI: Chỉ hiện khi bật Nhắc việc
              if (remind)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: DropdownButtonFormField<String>(
                    value: remindType,
                    decoration: const InputDecoration(
                      labelText: 'Hình thức nhắc nhở',
                      border: OutlineInputBorder(),
                    ),
                    items: options.map((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                    onChanged: (newValue) {
                      setState(() {
                        remindType = newValue!;
                      });
                    },
                  ),
                ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  final newTask = Task(
                    title: titleController.text,
                    time: timeController.text,
                    location: locationController.text,
                    remind: remind,
                    remindType: remind ? remindType : 'Không',
                  );
                  Navigator.pop(context, newTask);
                },
                child: const Text('Ghi lại công việc'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}