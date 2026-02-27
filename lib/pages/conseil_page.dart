import 'dart:math';

import 'package:advicely/widgets/copie_button.dart';
import 'package:advicely/widgets/generer_button.dart';
import 'package:advicely/widgets/panneau_central.dart';
import 'package:advicely/widgets/traduire_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class ConseilPage extends StatefulWidget {
  @override
  State<ConseilPage> createState() => _ConseilPageState();
}

class _ConseilPageState extends State<ConseilPage> {
  String _quote = "";
  bool _isEnglish = true;

  void _generateQuote() {
    final quotes = [
      "Life is what happens when you're busy making other plans.",
      "To be yourself in a world that is constantly trying to make you something else is the greatest accomplishment.",
    ];
    setState(() {
      _quote = quotes[Random().nextInt(quotes.length)];
      _isEnglish = true;
    });
  }

  void _toggleTranslation() {
    if (_quote.isEmpty) return;
    setState(() {
      if (_isEnglish) {
        // simple hardcoded translations for the two sample quotes
        if (_quote.startsWith('Life')) {
          _quote =
              "La vie est ce qui arrive quand vous êtes occupé à faire d'autres projets.";
        } else {
          _quote =
              "Être soi-même dans un monde qui tente constamment de faire de vous autre chose est la plus grande réussite.";
        }
      } else {
        // revert to english (same sample list order doesn't matter)
        if (_quote.startsWith('La vie')) {
          _quote = "Life is what happens when you're busy making other plans.";
        } else {
          _quote =
              "To be yourself in a world that is constantly trying to make you something else is the greatest accomplishment.";
        }
      }
      _isEnglish = !_isEnglish;
    });
  }

  void _copyQuote() {
    if (_quote.isEmpty) return;
    Clipboard.setData(ClipboardData(text: _quote));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF5A7D75),
        title: Text("Advicely", style: GoogleFonts.inter(color: Colors.white)),
        centerTitle: true,
      ),
      body: Container(
        constraints: BoxConstraints.expand(),
        color: Color(0xFFEDFFE4),
        padding: EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                "Conseil de vie",
                textAlign: TextAlign.center,
                style: GoogleFonts.enriqueta(
                  color: Color(0xFF2E554C),
                  fontSize: 32,
                ),
              ),
              SizedBox(height: 30),
              Center(
                child: SvgPicture.asset(
                  "assets/img/advicely.svg",
                  height: 86,
                  width: 90,
                  colorFilter: ColorFilter.mode(
                    Color(0xFF2E554C),
                    BlendMode.srcIn,
                  ),
                ),
              ),
              SizedBox(height: 30),
              PanneauCentral(
                texte: _quote.isEmpty ? "Appuyez sur générer" : _quote,
              ),
              SizedBox(height: 30),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        GenererButton(onPressed: _generateQuote),
                        SizedBox(height: 20),
                        TraduireButton(onPressed: _toggleTranslation),
                      ],
                    ),
                  ),
                  SizedBox(width: 30),
                  CopieButton(onPressed: _copyQuote),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
