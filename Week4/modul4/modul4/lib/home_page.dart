import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  new({super.key});

  final List<({int nilai, DateTime tanggal})> listNilai = [
    (nilai: 140, tanggal: DateTime(2023, 1, 1)),
    (nilai: 140, tanggal: DateTime(2023, 1, 1)),
    (nilai: 140, tanggal: DateTime(2023, 1, 1)),
    (nilai: 140, tanggal: DateTime(2023, 1, 1)),
    (nilai: 140, tanggal: DateTime(2023, 1, 1)),
    (nilai: 140, tanggal: DateTime(2023, 1, 1)),
    (nilai: 140, tanggal: DateTime(2023, 1, 1)),
    (nilai: 140, tanggal: DateTime(2023, 1, 1)),
    (nilai: 140, tanggal: DateTime(2023, 1, 1)),
    (nilai: 140, tanggal: DateTime(2023, 1, 1)),
    (nilai: 140, tanggal: DateTime(2023, 1, 1)),
    (nilai: 140, tanggal: DateTime(2023, 1, 1)),
    (nilai: 140, tanggal: DateTime(2023, 1, 1)),
    (nilai: 140, tanggal: DateTime(2023, 1, 1)),
    (nilai: 140, tanggal: DateTime(2023, 1, 1)),
    (nilai: 140, tanggal: DateTime(2023, 1, 1)),
    (nilai: 140, tanggal: DateTime(2023, 1, 1)),
    (nilai: 140, tanggal: DateTime(2023, 1, 1)),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 242, 242, 243),
      appBar: AppBar(
        centerTitle: false,
        title: CircleAvatar(backgroundImage: AssetImage('assets/images/1.jpg')),
        actions: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'Welcome',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 204, 0, 255),
                ),
              ),
              Text(
                'Nama : Pradipta - 103082400044',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueAccent,
                ),
              ),
            ],
          ),
        ],
      ),

      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            heroCard(context),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Text(
                    "Riwayat Tes",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: listNilai.length,
                itemBuilder: (context, index) {
                  final item = listNilai[index];
                  return Container(
                    margin: EdgeInsets.symmetric(horizontal: 10),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Tanggal Tes: "),
                            Text(
                              "${item.tanggal.day}/${item.tanggal.month}/${item.tanggal.year}",
                            ),
                          ],
                        ),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [Text("Nilai: "), Text("${item.nilai}")],
                        ),

                        Divider(color: Colors.grey),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget heroCard(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(20),
      width: MediaQuery.of(context).size.width,
      height: 150,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.blue,
            Colors.lightBlue,
            Colors.deepPurple,
            Colors.purple,
          ],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              "Hasil tes Anda",
              style: TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "LULUS",
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    Text("Listening", style: TextStyle(color: Colors.white)),
                    Text("80", style: TextStyle(color: Colors.white)),
                  ],
                ),
                Column(
                  children: [
                    Text("Structure", style: TextStyle(color: Colors.white)),
                    Text("100", style: TextStyle(color: Colors.white)),
                  ],
                ),
                Column(
                  children: [
                    Text("Reading", style: TextStyle(color: Colors.white)),
                    Text("90", style: TextStyle(color: Colors.white)),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
