import 'dart:async';
import 'dart:ui';

import 'package:flame/components.dart';

class MyRectangleComponent extends RectangleComponent{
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
    return super.onLoad();
  }

  void update(double dt) {
    position.add(velocity * speed * dt);
    if((target - position).length < speed * dt){
      position = target;
      velocity = Vector2.zero();
    }
    super.update(dt);
  }

  moveToTarget(Vector2 target){
    this.target = target;
    final direction = target - position;
    velocity = direction.normalized();
  }
}