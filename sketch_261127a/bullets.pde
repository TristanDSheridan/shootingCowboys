class Bullet {

  PVector location;
  PVector velocity;
  PVector acceleration;
  PVector size;
  color c;

  Bullet(float tempX, float tempY) {
    location = new PVector(tempX, tempY);
    velocity = new PVector(0.5, 0.5);
    acceleration = new PVector(0.1, 0.1);
    size = new PVector(3, 8);
    c = color(255, 255, 0);
  }

  void drawBullet() {
    fill(c);
    rect(location.x, location.y, size.x, size.y);
  }

  void moveBullet() {
    location.y -= velocity.y;
  }

  void speedUpBullet() {
    velocity.y += acceleration.y;
  }
}
