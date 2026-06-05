import 'package:fieldstaffdetails_app/fieldstaffdetails_app/leavelist.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';



class ApplyLeavePage extends StatefulWidget {
    final List<Map<String, String>> leaveList;

  const ApplyLeavePage({
    super.key,
    required this.leaveList,
  });


  @override
  State<ApplyLeavePage> createState() => _ApplyLeavePageState();

}


class _ApplyLeavePageState extends State<ApplyLeavePage> {
  bool isFullDay = true;

  final TextEditingController fromController = TextEditingController();
  final TextEditingController toController = TextEditingController();
  final TextEditingController reasonController = TextEditingController();

  String? selectedLeaveType;

  final List<String> leaveTypes = [
    "Casual Leave",
    "Sick Leave",
    "Emergency Leave",
    "Annual Leave",
  ];
  

Future<void> selectDate(TextEditingController controller) async {
  DateTime? pickedDate = await showDatePicker(
    context: context,
    initialDate: DateTime.now(),
    firstDate: DateTime.now(),
    lastDate: DateTime(2035),
  );

  if (pickedDate != null) {
    setState(() {
      controller.text =
          DateFormat('dd/MM/yyyy').format(pickedDate);
    });
  }
}
void applyLeave(
) {
  if (fromController.text.isEmpty) {
    showMessage("Please select From Date");
    return;
  }
  {
    setState(() {
  widget.leaveList.add({
    "title": "Leave Request",
    "date": "${fromController.text} - ${toController.text}",
    "type": selectedLeaveType ?? "",
    "status": "Pending",
  });
});
  }

  if (toController.text.isEmpty) {
    showMessage("Please select To Date");
    return;
  }


  DateTime fromDate =
      DateFormat('dd/MM/yyyy').parse(fromController.text);

  DateTime toDate =
      DateFormat('dd/MM/yyyy').parse(toController.text);

  if (toDate.isBefore(fromDate)) {
    showMessage("To Date cannot be before From Date");
    return;
  }

  if (reasonController.text.trim().isEmpty) {
    showMessage("Please enter reason");
    return;
  }

 if (selectedLeaveType == null) {
  showMessage("Please select Leave Type");
  return;
}

setState(() {

});


Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => LeaveListScreen(leaveList: [])

  ),
);

showDialog(
  context: context,
  builder: (context) => AlertDialog(
    title: const Text("Success"),
    content: const Text("Leave Applied Successfully"),
    actions: [
      TextButton(
        onPressed: () {
          Navigator.pop(context);

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => LeaveListScreen(
                leaveList: [],
              ),
            ),
          );
        },
        child: const Text("OK"),
      ),
    ],
  ),
);

}
  void showMessage(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  @override
  Widget build(BuildContext context) {
    const Color greenColor = Color(0xFF009966);

    return Scaffold(
      backgroundColor: const Color(0xffF8F8F8),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const Icon(Icons.arrow_back, color: Colors.black),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 15),
            child: CircleAvatar(
              backgroundColor: Colors.grey.shade200,
              child: Icon(Icons.person, color: Colors.black),
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Apply Leave",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 25),

            // Toggle
            Container(
              height: 55,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          isFullDay = true;
                        });
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: isFullDay
                              ? const LinearGradient(
                                  colors: [
                                    Color(0xFF003B36),
                                    Color(0xFF009966)
                                  ],
                                )
                              : null,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Center(
                          child: Text(
                            "Full Day",
                            style: TextStyle(
                              color: isFullDay
                                  ? Colors.white
                                  : Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          isFullDay = false;
                        });
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: !isFullDay
                              ? const LinearGradient(
                                  colors: [
                                    Color(0xFF003B36),
                                    Color(0xFF009966)
                                  ],
                                )
                              : null,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Center(
                          child: Text(
                            "Half Day",
                            style: TextStyle(
                              color: !isFullDay
                                  ? Colors.white
                                  : Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Column(
                children: [
                  // From
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "From",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

               TextFormField(
  controller: fromController,
  readOnly: true,
  onTap: () => selectDate(fromController),
  decoration: InputDecoration(
    hintText: "DD/MM/YYYY",
    suffixIcon: const Icon(Icons.calendar_month),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
    ),
  ),
),

                  const SizedBox(height: 20),

                  // To
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "To",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  TextField(
                    controller: toController,
                    readOnly: true,
                    onTap: () => selectDate(toController),
                    decoration: InputDecoration(
                      hintText: "DD/MM/YYYY",
                      suffixIcon: const Icon(Icons.calendar_month),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Reason",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  TextField(
                    controller: reasonController,
                    maxLines: 3,
                    decoration: InputDecoration(
                      hintText: "Enter Leave reason",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Leave Type",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  DropdownButtonFormField<String>(
                    value: selectedLeaveType,
                    hint: const Text("Select your Leave Type"),
                    items: leaveTypes.map((leave) {
                      return DropdownMenuItem(
                        value: leave,
                        child: Text(leave),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedLeaveType = value;
                      });
                    },
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 60),

            // Apply Button
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: applyLeave,
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: Ink(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF003B36),
                        Color(0xFF009966),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const Center(
                    child: Text(
                      "Apply",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: OutlinedButton(
                onPressed: () {
             Navigator.of(context).push(
  MaterialPageRoute(
    builder: (context) => LeaveListScreen(
      leaveList: [],
    ),
  ),
);
                },
                style: OutlinedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text(
                  "Leave List",
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}