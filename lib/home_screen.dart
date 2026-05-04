import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  List doctorSpecial = [
    {'name': "General", 'image': "assets/images/special_general.png"},
    {'name': "Neurologic", 'image': "assets/images/special_neurologic.png"},
    {'name': "Pediatric", 'image': "assets/images/special_Pediatric.png"},
    {'name': "Radiology", 'image': "assets/images/special_radiology.png"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(left: 16.0, right: 16.0, top: 56.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Card(
                elevation: 0,
                color: Colors.white,
                child: ListTile(
                  title: Text(
                    'Hi, Omar!',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
                  ),
                  subtitle: Text(
                    'How Are you Today?',
                    style: TextStyle(fontWeight: FontWeight.w400, fontSize: 12),
                  ),
                  trailing: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(9999),
                    ),
                    child: Icon(Icons.notifications_active_outlined),
                  ),
                ),
              ),
              SizedBox(height: 32),
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: double.infinity,
                    height: 167,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      color: Colors.blue,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(top: 16, left: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Book and \nSchedule with \nnearest doctor",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w400,
                              color: Colors.white,
                              height: 1.6,
                            ),
                          ),
                          SizedBox(height: 8),
                          Container(
                            width: 110,
                            height: 38,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: MaterialButton(
                              onPressed: () {},
                              child: Text(
                                "Find Nearby",
                                style: TextStyle(
                                  color: Colors.blue,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    right: 15,
                    bottom: 0,
                    child: Image.asset('assets/images/doctor_banar_home.png'),
                  ),
                ],
              ),
              SizedBox(height: 16),
              Row(
                children: [
                  Text(
                    'Doctor Speciality',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(width: 170),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      'See All',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.blue,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 100,
                child: ListView.separated(
                  separatorBuilder: (context, index) => SizedBox(width: 40),
                  scrollDirection: Axis.horizontal,
                  itemCount: doctorSpecial.length,
                  itemBuilder: (context, index) {
                    return Column(
                      children: [
                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(9999),
                            color: Color(0xffF4F8FF),
                          ),
                          child: Image.asset(
                            doctorSpecial[index]['image'],
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          doctorSpecial[index]['name'],
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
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
