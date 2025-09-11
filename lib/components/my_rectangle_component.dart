import 'dart:async';
import 'dart:ui';

import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame/effects.dart';
import 'package:flutter/material.dart';
import 'package:simple_penalty_game/components/ball.dart';

class MyRectangleComponent extends RectangleComponent with CollisionCallbacks{
  MyRectangleComponent({
    required super.position,
    required super.size,    
  }) : super(anchor: Anchor.center);

  Vector2 velocity = Vector2.zero();
  final double speed = 50;
  Vector2 target = Vector2.zero();

  @override
  Future<void> onLoad() async{
    paint = Paint()..color = const Color.fromARGB(255, 166, 148, 42);
    add(RectangleHitbox());
    return super.onLoad();
  }

  void update(double dt) {
    super.update(dt);
  }

  moveToTarget(Vector2 target){
    this.target = target;
    add(MoveEffect.by(target - position, EffectController(duration: 2, curve: Curves.easeInOut)));
  }

  @override
  void onCollisionStart(Set<Vector2> intersectionPoints, PositionComponent other){
    if(other is Ball){
      print('Player hits the ball');
    }
  }

  rotateSmothlyAndMoveToTarget(Vector2 target){
    add(
      RotateEffect.by(angleTo(target), 
      LinearEffectController(0.5),
      onComplete: moveToTarget(target))
    );
  }
}