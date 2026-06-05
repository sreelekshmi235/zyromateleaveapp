import 'package:flutter/material.dart';

class LeaveListScreen extends StatelessWidget {
  final List<Map<String, String>> leaveList;

  const LeaveListScreen({
    super.key,
    required this.leaveList,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F7F7),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              /// Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.arrow_back_ios),
                  ),
                  const CircleAvatar(
                    radius: 20,
                    backgroundColor: Color(0xffE5FFF6),
                    child: Icon(
                      Icons.person,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Leave List",
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              /// Leave Count
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 50,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Text(
                        "Your Leave ${leaveList.length}",
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              /// No Leave Applied
              if (leaveList.isEmpty)
                const Expanded(
                  child: Center(
                    child: Text(
                      "No Leave Applied",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                )
              else
                Expanded(
                  child: ListView.builder(
                    itemCount: leaveList.length,
                    itemBuilder: (context, index) {
                      final leave = leaveList[index];

                      Color statusColor = Colors.green;
                      IconData statusIcon = Icons.check_circle;

                      if (leave["status"] == "Pending") {
                        statusColor = Colors.orange;
                        statusIcon = Icons.access_time_filled;
                      }

                      if (leave["status"] == "Rejected") {
                        statusColor = Colors.red;
                        statusIcon = Icons.cancel;
                      }

                      return Container(
                        margin: const EdgeInsets.only(bottom: 15),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.shade200,
                              blurRadius: 6,
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            Text(
                              leave["title"] ?? "",
                              style: TextStyle(
                                color: Colors.grey.shade600,
                              ),
                            ),

                            const SizedBox(height: 5),

                            Text(
                              leave["date"] ?? "",
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 5),

                            Text(
                              leave["type"] ?? "",
                              style: const TextStyle(
                                color: Colors.amber,
                                fontWeight: FontWeight.w600,
                              ),
                            ),

                            const SizedBox(height: 18),

                            Row(
                              children: [
                                const Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                                const SizedBox(width: 5),
                                const Text("Create"),

                                const SizedBox(width: 8),
                                const Text("—"),

                                const SizedBox(width: 8),

                                const Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                                const SizedBox(width: 5),
                                const Text("Review"),

                                const SizedBox(width: 8),
                                const Text("—"),

                                const SizedBox(width: 8),

                                Icon(
                                  statusIcon,
                                  color: statusColor,
                                ),

                                const SizedBox(width: 5),

                                Text(
                                  leave["status"] ?? "",
                                  style: TextStyle(
                                    color: statusColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}