import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todolist/modul/data.dart';
import 'package:todolist/modul/datePro.dart';
import 'package:todolist/modul/newProvider.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  int selectedindex = 0;

  final List<String> listweak = [
    "Mon",
    "Tue",
    "Wed",
    "Thu",
    "Fri",
    "Sat",
    "Sun",
  ];

  String getDayName(int dayIndex) {
    int startWeekDay = 1;
    return listweak[(startWeekDay + dayIndex) % 7];
  }

  TextEditingController aboutController = TextEditingController();
  TextEditingController dateController = TextEditingController();
  TextEditingController timeController = TextEditingController();
  TextEditingController timeendController = TextEditingController();

  void MyshowDialog() {
    final provider = context.read<listProvider>();
    showDialog(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        title: Text(
          "Vazifa qo'shing",
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
        ),
        content: SizedBox(
          height: 350,
          child: Column(
            children: [
              TextField(
                controller: aboutController,
                maxLines: 2,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Vazifa haqida...",
                ),
              ),
              SizedBox(height: 12),
              SizedBox(
                height: 60,
                child: TextField(
                  controller: dateController,
                  readOnly: true,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    suffixIcon: IconButton(
                      icon: Icon(Icons.date_range),
                      onPressed: () async {
                        DateTime? pickedDate = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(2020),
                          lastDate: DateTime(2030),
                        );
                        if (pickedDate != null) {
                          dateController.text =
                              "${pickedDate.day}.${pickedDate.month}.${pickedDate.year}";
                        }
                      },
                    ),
                    hintText: "Sana tanlang",
                  ),
                ),
              ),
              SizedBox(height: 8),
              SizedBox(
                height: 60,
                child: TextField(
                  controller: timeController,
                  readOnly: true,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    suffixIcon: IconButton(
                      icon: Icon(Icons.timer_rounded),
                      onPressed: () async {
                        TimeOfDay? pickedtime = await showTimePicker(
                          context: context,
                          initialTime: TimeOfDay.now(),
                        );
                        if (pickedtime != null) {
                          timeController.text =
                              "${pickedtime.hour.toString().padLeft(2, '0')}:${pickedtime.minute.toString().padLeft(2, '0')}";
                        }
                      },
                    ),
                    hintText: "Boshlanish vaqti",
                  ),
                ),
              ),
              SizedBox(height: 8),
              SizedBox(
                height: 60,
                child: TextField(
                  controller: timeendController,
                  readOnly: true,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    suffixIcon: IconButton(
                      icon: Icon(Icons.timer_rounded),
                      onPressed: () async {
                        TimeOfDay? pickedtime = await showTimePicker(
                          context: context,
                          initialTime: TimeOfDay.now(),
                        );
                        if (pickedtime != null) {
                          timeendController.text =
                              "${pickedtime.hour.toString().padLeft(2, '0')}:${pickedtime.minute.toString().padLeft(2, '0')}";
                        }
                      },
                    ),
                    hintText: "Tugash vaqti",
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Bekor qilish"),
          ),
          ElevatedButton(
            onPressed: () {
              provider.addlists(
                about: aboutController.text,
                date: dateController.text,
                startTime: timeController.text,
                endTime: timeendController.text,
                how: 0,
              );
              aboutController.clear();
              dateController.clear();
              timeController.clear();
              timeendController.clear();
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue.shade700,
            ),
            child: Text(
              "Qo'shish",
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  final ScrollController controller = ScrollController();

  void otamendi(int index) {
    double itemHeight = 170 + 20; // item + separator
    double position = index * itemHeight;
    controller.animateTo(
      position,
      duration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<listProvider>();
    final filteredlist = provider.getTodosByDate(selectedindex + 1);

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: MyshowDialog,
        backgroundColor: Colors.blue,
        shape: CircleBorder(),
        child: Icon(Icons.add, size: 24),
      ),
      body: CustomScrollView(
        controller: controller,
        slivers: [
          SliverAppBar(
            elevation: 20,
            leading: Icon(Icons.arrow_back_ios, color: Colors.black),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "October",
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
                ),
                Text(
                  "${provider.lists.length} tasks",
                  style: TextStyle(fontWeight: FontWeight.w300, fontSize: 14),
                ),
              ],
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 10.0),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(width: 0.5, color: Colors.black),
                  ),
                  child: Icon(
                    Icons.calendar_month_rounded,
                    color: Colors.green,
                  ),
                ),
              ),
            ],
            expandedHeight: 150,
            flexibleSpace: FlexibleSpaceBar(
              background: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: SizedBox(
                      height: 80,
                      child: ListView.builder(
                        itemCount: 31,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          final isSelected = selectedindex == index;
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedindex = index;
                              });
                            },
                            child: Card(
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: isSelected
                                      ? Colors.green
                                      : Colors.white,
                                ),
                                width: 60,
                                height: 60,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      "${index + 1}",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14,
                                        color: isSelected
                                            ? Colors.white
                                            : Colors.black,
                                      ),
                                    ),
                                    Text(
                                      getDayName(index),
                                      style: TextStyle(
                                        fontWeight: FontWeight.w300,
                                        fontSize: 12,
                                        color: isSelected
                                            ? Colors.white
                                            : Colors.black54,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          filteredlist.isEmpty
              ? SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.all(40),
                    child: Center(
                      child: Text(
                        "Bu sanada vazifa yo‘q",
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                  ),
                )
              : SliverList.separated(
                  itemCount: filteredlist.length,
                  itemBuilder: (context, index) {
                    final modul = filteredlist[index];
                    return Container(
                      width: double.infinity,
                      height: 150,
                      child: Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(top: 12.0),
                                  child: Text("${modul.starttime}"),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 12.0),
                                  child: Text("${modul.endtime}"),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            flex: 8,
                            child: Card(
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(25),
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.horizontal(
                                            left: Radius.circular(25),
                                          ),
                                          color: Colors.orange.shade400,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 24,
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                          left: 8.0,
                                          top: 6,
                                          bottom: 10,
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Project Day: ${modul.date} October",
                                              style: TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            Text(
                                              "${modul.name}",
                                              style: TextStyle(
                                                fontWeight: FontWeight.w700,
                                                fontSize: 19,
                                              ),
                                            ),
                                            Spacer(),
                                            Row(
                                              children: [
                                                Icon(Icons.timer_sharp),
                                                Text(
                                                  "${modul.starttime} - ${modul.endtime}",
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                  separatorBuilder: (context, index) =>
                      SizedBox(height: 20, width: double.infinity),
                ),
        ],
      ),
    );
  }
}
