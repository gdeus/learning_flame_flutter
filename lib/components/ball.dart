import 'package:flame/collisions.dart';
import 'package:flame/components.dart';

class Ball extends CircleComponent{
  Ball({required super.radius, required super.position}) : super(anchor: Anchor.center, children: [CircleHitbox(collisionType: CollisionType.passive)]);
}