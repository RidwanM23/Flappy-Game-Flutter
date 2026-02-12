import 'dart:math';

import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flame/input.dart';
import 'package:flutter/material.dart';

class FlappyGame extends FlameGame with TapDetector {
  // Bird
  double birdY = 300;
  double velocity = 0;
  final double gravity = 900;
  final double jumpForce = -300;

  // Pipes
  double pipeX = 400;
  double pipeGap = 180;
  double pipeHeight = 200;

  int score = 0;
  bool gameOver = false;

  @override
  Future<void> onLoad() async {
    pipeX = size.x;
  }

  @override
  void update(double dt) {
    super.update(dt);

    if (gameOver) return;

    velocity += gravity * dt;
    birdY += velocity * dt;

    pipeX -= 200 * dt;
    if (pipeX < -80) {
      pipeX = size.x;
      pipeHeight = Random().nextDouble() * 300 + 50;
      score++;
    }

    if (birdY < 0 || birdY > size.y - 40) {
      gameOver = true;
    }

    if (pipeX < 80 && pipeX + 80 > 40) {
      if (birdY < pipeHeight || birdY + 40 > pipeHeight + pipeGap) {
        gameOver = true;
      }
    }
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);

    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.x, size.y),
      Paint()..color = Colors.blueAccent,
    );

    canvas.drawRect(
      Rect.fromLTWH(40, birdY, 40, 40),
      Paint()..color = Colors.yellow,
    );

    canvas.drawRect(
      Rect.fromLTWH(pipeX, 0, 80, pipeHeight),
      Paint()..color = Colors.green,
    );

    canvas.drawRect(
      Rect.fromLTWH(pipeX, pipeHeight + pipeGap, 80, size.y),
      Paint()..color = Colors.green,
    );

    _drawText(canvas, 'Score: $score', 20, 40);

    if (gameOver) {
      _drawText(canvas, 'Game Over', size.x / 2 - 80, size.y / 2);
      _drawText(canvas, 'Tap to Restart', size.x / 2 - 100, size.y / 2 + 40);
    }
  }

  @override
  void onTapDown(TapDownInfo info) {
    if (gameOver) {
      resetGame();
    } else {
      velocity = jumpForce;
    }
  }

  void resetGame() {
    birdY = 300;
    velocity = 0;
    pipeX = size.x;
    score = 0;
    gameOver = false;
  }

  void _drawText(Canvas canvas, String text, double x, double y) {
    final tp = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    tp.layout();
    tp.paint(canvas, Offset(x, y));
  }
}