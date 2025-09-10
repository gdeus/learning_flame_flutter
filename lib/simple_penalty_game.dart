import 'dart:async';

import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:simple_penalty_game/components/my_position_component.dart';
import 'package:simple_penalty_game/components/my_rectangle_component.dart';

class SimplePenaltyGame extends FlameGame with TapCallbacks {
  late MyRectangleComponent rectangle;

  @override
  Future<void> onLoad() async{
    add(MyPositionComponent());
    rectangle = MyRectangleComponent(position: size / 2, size: Vector2.all(50));
    add(rectangle);
    return super.onLoad();
  }
  @override
  void update(double dt) {
    super.update(dt);
  }

  void onTapDown(TapDownEvent event) {
    print(event.localPosition);
    rectangle.lookAt(event.localPosition);
    rectangle.moveToTarget(event.localPosition);
    super.onTapDown(event);
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
  }
}