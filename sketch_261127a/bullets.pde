class Bullet {

  PVector location;
  PVector velocity;
  PVector acceleration;
  PVector size;
  color allyCol;
  color enemyCol;
  boolean allyBulletChecker;

  Bullet(float tempX, float tempY) {
    location = new PVector(tempX, tempY);
    velocity = new PVector(0.5, 0.5);
    acceleration = new PVector(0.1, 0.1);
    size = new PVector(3, 8);
    allyCol = color(255, 255, 0);
    enemyCol = color(255, 180, 0);
    allyBulletChecker = false;
  }

  void drawBullet() {
    if (allyBulletChecker) {
      fill(allyCol);
    } else {
      fill(enemyCol);
    }
    rect(location.x, location.y, size.x, size.y);
  }

  void moveBullet() {
    if (allyBulletChecker) {
      location.y -= velocity.y;
    } else if (!allyBulletChecker) {
      location.y += velocity.y;
    }
  }

  void speedUpBullet() {
    velocity.y += acceleration.y;
  }
}
