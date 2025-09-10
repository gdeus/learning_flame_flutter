import 'dart:async';
import 'dart:ui';

import 'package:flame/components.dart';

class MyPositionComponent extends PositionComponent{
  @override
  Future<void> onLoad() async{
    position = Vector2(100, 100);
    size = Vector2(50, 50);
    anchor = Anchor.center;
    angle = 45;
    return super.onLoad();
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    canvas.drawRect(size.toRect(), Paint()..color = const Color.fromARGB(255, 52, 19, 19));
  }
}