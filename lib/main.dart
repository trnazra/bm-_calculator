import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: BMIPage());
  }
}

class BMIPage extends StatefulWidget {
  @override
  State<BMIPage> createState() => _BMIPageState();
}

class _BMIPageState extends State<BMIPage> {
  // Değişkenler (Boy, kilo ve yaş orijinal int tipine geri döndürüldü)
  int height = 170;
  int weight = 60;
  int age = 19;
  String gender = "";

  // Hesaplanan geçmiş sonuçları tutacak liste
  List<String> bmiHistory = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFF0F5),
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: Color(0xFFFFB6C1),
        title: Text(
          "BMI CALCULATOR",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            decoration: TextDecoration.none,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            // CİNSİYET (flex: 3)
            Expanded(
              flex: 3,
              child: Row(
                children: [
                  // KADIN
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          gender = "Kadın";
                        });
                      },
                      child: Container(
                        margin: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: gender == "Kadın"
                              ? Color(0xFFFF69B4)
                              : Color(0xFFFFD1DC),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.female, size: 90, color: Colors.white),
                            SizedBox(height: 10),
                            Text(
                              "Kadın",
                              style: TextStyle(
                                decoration: TextDecoration.none,
                                color: Colors.white,
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // ERKEK
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          gender = "Erkek";
                        });
                      },
                      child: Container(
                        margin: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: gender == "Erkek"
                              ? Color(0xFFFF69B4)
                              : Color(0xFFFFD1DC),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.male, size: 90, color: Colors.white),
                            SizedBox(height: 10),
                            Text(
                              "Erkek",
                              style: TextStyle(
                                decoration: TextDecoration.none,
                                color: Colors.white,
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // BOY - + VE - BUTONLARI GERİ GETİRİLDİ, MAX 250 YAPILDI (flex: 3)
            Expanded(
              flex: 3,
              child: Container(
                width: double.infinity,
                margin: EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: Color(0xFFFFD1DC),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "$height cm",
                      style: TextStyle(
                        decoration: TextDecoration.none,
                        fontSize: 45,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFFFF69B4),
                            shadowColor: Colors.transparent,
                            elevation: 0,
                            shape: CircleBorder(),
                            padding: EdgeInsets.all(15),
                          ),
                          onPressed: () {
                            setState(() {
                              // Boyun 100 cm'den aşağı düşmesini engeller
                              if (height > 100) height--;
                            });
                          },
                          child: Icon(Icons.remove, color: Colors.white),
                        ),
                        SizedBox(width: 20),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFFFF69B4),
                            shadowColor: Colors.transparent,
                            elevation: 0,
                            shape: CircleBorder(),
                            padding: EdgeInsets.all(15),
                          ),
                          onPressed: () {
                            setState(() {
                              // İstediğiniz gibi maksimum boy sınırı 250 yapıldı
                              if (height < 250) height++;
                            });
                          },
                          child: Icon(Icons.add, color: Colors.white),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // KİLO VE YAŞ (flex: 3)
            Expanded(
              flex: 3,
              child: Row(
                children: [
                  // KİLO
                  Expanded(
                    child: Container(
                      margin: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: Color(0xFFFFD1DC),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "$weight",
                            style: TextStyle(
                              decoration: TextDecoration.none,
                              fontSize: 45,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 15),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Color(0xFFFF69B4),
                                  shadowColor: Colors.transparent,
                                  elevation: 0,
                                  shape: CircleBorder(),
                                  padding: EdgeInsets.all(15),
                                ),
                                onPressed: () {
                                  setState(() {
                                    weight--;
                                  });
                                },
                                child: Icon(Icons.remove, color: Colors.white),
                              ),
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Color(0xFFFF69B4),
                                  shadowColor: Colors.transparent,
                                  elevation: 0,
                                  shape: CircleBorder(),
                                  padding: EdgeInsets.all(15),
                                ),
                                onPressed: () {
                                  setState(() {
                                    weight++;
                                  });
                                },
                                child: Icon(Icons.add, color: Colors.white),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  // YAŞ
                  Expanded(
                    child: Container(
                      margin: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: Color(0xFFFFD1DC),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "$age",
                            style: TextStyle(
                              decoration: TextDecoration.none,
                              fontSize: 45,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 15),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Color(0xFFFF69B4),
                                  shadowColor: Colors.transparent,
                                  elevation: 0,
                                  shape: CircleBorder(),
                                  padding: EdgeInsets.all(15),
                                ),
                                onPressed: () {
                                  setState(() {
                                    age--;
                                  });
                                },
                                child: Icon(Icons.remove, color: Colors.white),
                              ),
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Color(0xFFFF69B4),
                                  shadowColor: Colors.transparent,
                                  elevation: 0,
                                  shape: CircleBorder(),
                                  padding: EdgeInsets.all(15),
                                ),
                                onPressed: () {
                                  setState(() {
                                    age++;
                                  });
                                },
                                child: Icon(Icons.add, color: Colors.white),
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

            // CALCULATE BUTTON (flex: 1)
            Expanded(
              flex: 1,
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFFF69B4),
                    shadowColor: Colors.transparent,
                    elevation: 0,
                  ),
                  onPressed: () {
                    double bmi = weight / ((height / 100) * (height / 100));
                    String result = "";

                    if (bmi < 18.5) {
                      result = "Zayıf";
                    } else if (bmi < 25) {
                      result = "Normal";
                    } else if (bmi < 30) {
                      result = "Kilolu";
                    } else {
                      result = "Obez";
                    }

                    // Yeni sonucu listenin en başına ekler
                    setState(() {
                      bmiHistory.insert(
                        0,
                        "Boy: $height cm | BMI: ${bmi.toStringAsFixed(1)} ($result)",
                      );
                    });

                    // Orijinal AlertDialog yapınız aynen korundu
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          backgroundColor: Color(0xFFFFF0F5),
                          title: Text(
                            "BMI SONUCU",
                            style: TextStyle(
                              decoration: TextDecoration.none,
                              color: Colors.pink,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          content: Text(
                            "Cinsiyet: $gender\n\n"
                            "BMI: ${bmi.toStringAsFixed(1)}\n\n"
                            "Durum: $result",
                            style: TextStyle(
                              decoration: TextDecoration.none,
                              fontSize: 22,
                            ),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: Text(
                                "Tamam",
                                style: TextStyle(
                                  decoration: TextDecoration.none,
                                  color: Colors.pink,
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  child: Text(
                    "CALCULATE",
                    style: TextStyle(
                      decoration: TextDecoration.none,
                      fontSize: 25, // İstediğiniz orijinal yazı boyutu
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),

            // EN ALTTAKİ LİSTE ALANI (flex: 2)
            Expanded(
              flex: 2,
              child: Container(
                margin: EdgeInsets.only(top: 10),
                child: bmiHistory.isEmpty
                    ? Center(
                        child: Text(
                          "Geçmiş temiz",
                          style: TextStyle(
                            color: Colors.grey[500],
                            fontSize: 14,
                          ),
                        ),
                      )
                    : ListView.builder(
                        itemCount: bmiHistory.length,
                        itemBuilder: (context, index) {
                          return Card(
                            color: Color(0xFFFFD1DC),
                            elevation: 0,
                            margin: EdgeInsets.symmetric(vertical: 4),
                            child: ListTile(
                              dense: true,
                              title: Text(
                                bmiHistory[index],
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              trailing: Icon(
                                Icons.history,
                                color: Colors.white,
                                size: 20,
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
    );
  }
}
