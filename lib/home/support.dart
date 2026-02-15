import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fly_ziki/backend/ticketfound.dart';

class Support extends StatefulWidget {
  const Support({super.key});

  @override
  State<Support> createState() => _SupportState();
}

class _SupportState extends State<Support> {
  final _idController = TextEditingController();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _keyForm = GlobalKey<FormState>();

  TicketFound t = TicketFound();

  // 0: Cancel Ticket, 1: Change Name, 2: Change Number
  int activeMode = 0;
  bool hasSelected = false;
  String delete = '';

  void _submit2() async {
    if (activeMode == 1 || hasSelected == true) {
      String name = _nameController.text;
      String id = await t.cname(_idController.text, name);
      if (id == 'Name Changed') {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Center(
              child: Text(
                '$id ${_idController.text}',
                style: TextStyle(color: Colors.deepPurple),
              ),
            ),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Center(
              child: Text(
                '$id ${_idController.text}',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ),
        );
      }
    }
  }

  void submit3() async {
    if (activeMode == 2 || hasSelected == true) {
      String phone = _phoneController.text;
      String id = await t.cnum(_idController.text, phone);
      if (id == 'Number Changed') {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Center(
              child: Text(
                '$id ${_idController.text}',
                style: TextStyle(color: Colors.green),
              ),
            ),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Center(
              child: Text(
                '$id ${_idController.text}',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ),
        );
      }
    }
  }

  void _submit() async {
    if (_keyForm.currentState!.validate()) {
      if (activeMode == 0 || hasSelected == true) {
        delete = await t.del(_idController.text);
        if (delete == 'Deleted') {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('$delete ${_idController.text}')),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('$delete ${_idController.text}')),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Card(
              margin: EdgeInsets.zero,
              color: Colors.white,
              child: SizedBox(
                width: double.infinity,
                height: 80,
                child: const Center(
                  child: Text(
                    'Support',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple,
                    ),
                  ),
                ),
              ),
            ),

            // Main Content Area
            Expanded(
              child: Card(
                margin: const EdgeInsets.all(10),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Form(
                    key: _keyForm,
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          const SizedBox(height: 30),

                          // DYNAMIC AREA: Shows ID first, then the specific action field
                          _buildDynamicInputArea(),

                          const SizedBox(height: 30),

                          // BUTTONS
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              _buildSupportButton(
                                "Cancel Ticket",
                                Icons.cancel,
                                0,
                              ),
                              const SizedBox(height: 10),
                              _buildSupportButton(
                                "Change Name",
                                Icons.person_2_rounded,
                                1,
                              ),
                              const SizedBox(height: 10),
                              _buildSupportButton(
                                "Change Number",
                                Icons.phone_android,
                                2,
                              ),
                            ],
                          ),
                          const SizedBox(height: 40),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDynamicInputArea() {
    if (!hasSelected) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 20),
        child: Text(
          "Please select an option below",
          style: TextStyle(color: Colors.grey),
        ),
      );
    }

    return Column(
      children: [
        // ID Field - ALWAYS shown regardless of which button is pressed
        _buildTextField(
          _idController,
          "Ticket ID",
          CupertinoIcons.search,
          TextInputType.number,
        ),

        const SizedBox(height: 15),

        // Action Specific Fields
        if (activeMode == 1)
          _buildTextField(
            _nameController,
            "New Name",
            CupertinoIcons.person,
            TextInputType.text,
          )
        else if (activeMode == 2)
          _buildTextField(
            _phoneController,
            "New Number",
            CupertinoIcons.phone,
            TextInputType.phone,
          ),

        const SizedBox(height: 25),

        ElevatedButton(
          onPressed: activeMode == 0
              ? _submit
              : activeMode == 1
              ? _submit2
              : activeMode == 2
              ? submit3
              : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.deepPurple,
            foregroundColor: Colors.white,
            minimumSize: const Size(200, 45),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
          child: const Text("Submit Request"),
        ),
      ],
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String label,
    IconData icon,
    TextInputType type,
  ) {
    return TextFormField(
      controller: controller,
      keyboardType: type,
      textAlign: TextAlign.center,

      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.deepPurple),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
        contentPadding: const EdgeInsets.symmetric(vertical: 10),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Enter $label';
        }
        if (label == 'Ticket ID') {
          if (value.length != 6) {
            return 'ID Contain 6 Digits';
          }
        }
        if (label == 'New Number') {
          if (value.length != 10) {
            return 'Number Contain 10 Digits';
          }
        }
        return null;
      },
    );
  }

  Widget _buildSupportButton(String label, IconData icon, int mode) {
    return ElevatedButton.icon(
      onPressed: () {
        setState(() {
          activeMode = mode;
          hasSelected = true;

          _nameController.clear();
          _phoneController.clear();
          _keyForm.currentState?.reset();
        });
      },
      icon: Icon(icon, color: Colors.white),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
