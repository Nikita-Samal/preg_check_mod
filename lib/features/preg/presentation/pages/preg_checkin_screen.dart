import 'package:flutter/material.dart';

class PregCheckinScreen extends StatefulWidget {
  const PregCheckinScreen({super.key});

  @override
  State<PregCheckinScreen> createState() => _PregCheckinScreenState();


}

class _PregCheckinScreenState extends State<PregCheckinScreen> {
  final weekController = TextEditingController();
  final notesController = TextEditingController();

  String? selectedSeverity;

  final List<String> symptoms = [
    'Nausea',
    'Fatigue',
    'Cramps',
    'Headache',
    'Dizziness',
    'Spotting',
    'Back Pain',
    'Other',
  ];

  List<String> selectedSymptoms = [];

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pregnancy Check-In'),
        backgroundColor: Colors.lightBlue,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            _buildPregnancyWeekField(),

            const SizedBox(height: 20),

            _buildSymptomsSection(),

            const SizedBox(height: 20),

            _buildSeverityDropdown(),

            const SizedBox(height: 20),

            _buildNotesField(),

            const SizedBox(height: 30),

            _buildSubmitButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildPregnancyWeekField() {
    return TextFormField(
      controller: weekController,
      keyboardType: TextInputType.number,
      decoration: const InputDecoration(
        labelText: 'Pregnancy Week',
        border: OutlineInputBorder(),
      ),
    );
  }

  Widget _buildSymptomsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Symptoms',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        ...symptoms.map(
              (symptom) => CheckboxListTile(
            title: Text(symptom),
            value: selectedSymptoms.contains(symptom),
            onChanged: (value) {
              setState(() {
                if (value == true) {
                  selectedSymptoms.add(symptom);
                } else {
                  selectedSymptoms.remove(symptom);
                }
              });
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSeverityDropdown() {
    return DropdownButtonFormField<String>(
      value: selectedSeverity,
      decoration: const InputDecoration(
        labelText: 'Severity',
        border: OutlineInputBorder(),
      ),
      items: const [
        DropdownMenuItem(
          value: 'Mild',
          child: Text('Mild'),
        ),
        DropdownMenuItem(
          value: 'Moderate',
          child: Text('Moderate'),
        ),
        DropdownMenuItem(
          value: 'Severe',
          child: Text('Severe'),
        ),
      ],
      onChanged: (value) {
        setState(() {
          selectedSeverity = value;
        });
      },
    );
  }

  Widget _buildNotesField() {
    return TextFormField(
      controller: notesController,
      maxLines: 4,
      decoration: const InputDecoration(
        labelText: 'Notes (Optional)',
        border: OutlineInputBorder(),
      ),
    );
  }

  Widget _buildSubmitButton() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: _submit,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.lightBlue,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: const Text(
          'Submit',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
  void _submit() {
    if (weekController.text.isEmpty) {
      _showMessage('Pregnancy week is required');
      return;
    }

    if (selectedSymptoms.isEmpty) {
      _showMessage(
        'Please select at least one symptom',
      );
      return;
    }

    if (selectedSeverity == null) {
      _showMessage(
        'Please select severity',
      );
      return;
    }

    _showMessage('Validation Successful');


    // context.read<PregCheckModBloc>().add(
    //   SubmitPregnancyCheckIn(...)
    // );
  }


}
