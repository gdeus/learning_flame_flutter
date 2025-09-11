import 'dart:async';

import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:simple_penalty_game/components/ball.dart';
import 'package:simple_penalty_game/components/my_position_component.dart';
import 'package:simple_penalty_game/components/my_rectangle_component.dart';

class SimplePenaltyGame extends FlameGame with TapCallbacks, HasCollisionDetection {
  late MyRectangleComponent rectangle;
  late Ball ball;

  @override
  Future<void> onLoad() async{
    rectangle = MyRectangleComponent(position: size / 2, size: Vector2.all(50));
    add(rectangle);
    ball = Ball(radius: 20, position: Vector2(100, 100));
    add(ball);
    return super.onLoad();
  }

  @override
  void update(double dt) {
    super.update(dt);
  }

  void onTapDown(TapDownEvent event) {
    rectangle.rotateSmothlyAndMoveToTarget(event.localPosition);
    super.onTapDown(event);
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
  }
}