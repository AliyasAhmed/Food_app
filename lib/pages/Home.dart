import 'package:flutter/material.dart';
import 'package:mobile_app/models/catagory_model.dart';
import 'package:mobile_app/models/diet_models.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List catagories = [];
  List diets = [];

  // void _getCatagories() {
  //   catagories = CatagoryModel.getCatagories();
  // }

  // void _getDiets() {
  //   diets = DietModel.getDiests();
  //   catagories = CatagoryModel.getCatagories();
  // }
  void _getInfo() {
    diets = DietModel.getDiests();
    catagories = CatagoryModel.getCatagories();
  }

  @override
  Widget build(BuildContext context) {
    // _getCatagories();
    _getInfo();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "BreakFast",
          style: TextStyle(
            color: Colors.black,
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        leading: GestureDetector(
          onTap: () {},
          child: Container(
            margin: EdgeInsets.all(10),
            alignment: Alignment.center,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
            child: const Icon(Icons.arrow_back, color: Colors.black, size: 20),
          ),
        ),
        actions: [
          GestureDetector(
            onTap: () {},
            child: Container(
              margin: EdgeInsets.all(10),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.notification_add,
                color: Colors.black,
                size: 20,
              ),
            ),
          ),
        ],
        backgroundColor: Colors.white,
      ),
      backgroundColor: Colors.white,
      body: ListView(
        children: [
          Container(
            margin: EdgeInsets.only(top: 40, left: 20, right: 20),
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: const Color.fromARGB(255, 156, 156, 156),
                  blurRadius: 20,
                  spreadRadius: 0.0,
                ),
              ],
            ),
            child: TextField(
              decoration: InputDecoration(
                filled: true,
                contentPadding: EdgeInsets.all(10),
                hintText: "Search",
                hintStyle: TextStyle(fontWeight: FontWeight.bold),
                prefixIcon: Icon(Icons.search),
                suffixIcon: SizedBox(
                  width: 100,
                  child: IntrinsicHeight(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        VerticalDivider(
                          color: Colors.black,
                          indent: 10,
                          endIndent: 10,
                          thickness: 0.4,
                        ),
                        Padding(
                          padding: EdgeInsets.all(10),
                          child: Icon(Icons.set_meal),
                        ),
                      ],
                    ),
                  ),
                ),
                fillColor: const Color.fromARGB(255, 255, 255, 255),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          // ! Catagories Section
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 40),
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Text(
                  "Catagory",
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20),
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          Container(
            height: 150,
            child: ListView.separated(
              itemCount: catagories.length,
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.only(left: 20, right: 20),
              separatorBuilder: (context, index) => SizedBox(width: 20),
              itemBuilder: (context, index) {
                return Container(
                  width: 120,
                  decoration: BoxDecoration(
                    color: catagories[index].boxColor.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(catagories[index].icon),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          catagories[index].name,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          SizedBox(height: 40),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Text(
                  "Recommendation\nfor diet",
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20),
                ),
              ),
            ],
          ),
          SizedBox(height: 40),
          Container(
            height: 240,
            child: ListView.separated(
              itemBuilder: (context, index) {
                return Container(
                  width: 210,
                  decoration: BoxDecoration(
                    color: diets[index].boxColor.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(diets[index].icon, size: 40),
                      ),

                      Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: Container(
                          child: Text(
                            diets[index].name,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      Text(
                        diets[index].level +
                            '  ' +
                            diets[index].duration +
                            '  ' +
                            diets[index].calories,
                        style: TextStyle(
                          color: const Color.fromARGB(103, 0, 0, 0),
                        ),
                      ),
                      Container(
                        height: 35,
                        width: 110,
                        child: Center(
                          child: Text(
                            "view",
                            style: TextStyle(
                              color: diets[index].viewSelected
                                  ? Colors.white
                                  : Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              diets[index].viewSelected
                                  ? const Color.fromARGB(127, 54, 244, 203)
                                  : Colors.transparent,
                              diets[index].viewSelected
                                  ? const Color.fromARGB(158, 28, 89, 201)
                                  : Colors.transparent,
                            ],
                          ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ],
                  ),
                );
              },

              separatorBuilder: (context, index) => (SizedBox(width: 25)),
              itemCount: diets.length,
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(left: 20, right: 20),
            ),
          ),
          SizedBox(height: 40),
          Container(
            child: ListView.separated(
              itemCount: diets.length,
              shrinkWrap: true,
              padding: EdgeInsets.all(10),
              separatorBuilder: (context, index) =>
                  (SizedBox(height: 50, width: 100)),
              scrollDirection: Axis.vertical,
              itemBuilder: (context, index) {
                return Container(
                  width: 120,
                  height: 150,
                  decoration: BoxDecoration(
                    color: diets[index].boxColor.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Container(
                    height: 120,
                    width: double.infinity,
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Icon(diets[index].icon, size: 40),
                              SizedBox(height: 20),

                              Text(
                                diets[index].name,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          Text(
                            // your calorie info
                            '${diets[index].calories} kcal',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.black54,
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
        ],
      ),
    );
  }
}
