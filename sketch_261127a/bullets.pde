class Bullet {

  PVector location; //Location PVector
  PVector velocity; //Velocity PVector to effect location
  PVector acceleration; //acceleration PVector to speedup bullets over time
  PVector size; //Size PVector to know the size of the bullets
  color allyCol; //Colour for the ally bullets
  color enemyCol; //Colour for the bandit bullets
  boolean allyBulletChecker; //boolean which checks to see if this class will be loaded for the player or the bandit

  Bullet(float tempX, float tempY) { 
    location = new PVector(tempX, tempY); //Make locatioin a new PVector which accepts tempX and tempY
    velocity = new PVector(0.5, 0.5); //Set the velocity PVector values
    acceleration = new PVector(0.5, 0.5); //Set the acceleration PVector values
    size = new PVector(3, 8); //Set the size of the bullets
    allyCol = color(255, 255, 0); //Set the colour of the player's bullets to yellow 
    enemyCol = color(255, 180, 0); //Set the colour of the bandit's bullets too orange
    allyBulletChecker = false; //Set the bullet checker to initally be false (arbitrary)
  }
//Draw the bullets to the screen function//
  void drawBullet() {
    if (allyBulletChecker) { //If the player bullets are the one's being loaded, make them the ally colour
      fill(allyCol);
    } else { //Otherwise, set the bullets to the bandit's colour
      fill(enemyCol);
    }
    rect(location.x, location.y, size.x, size.y); //Draw the bullets at the locations specified in the constructor
  }

//Move the bullets
  void moveBullet() {
    if (allyBulletChecker) { //If the bullets are the player's, make the bullets go upwards
      location.y -= velocity.y;
    } else if (!allyBulletChecker) { //if the bullets are the bandit's, make the bullets go downwards
      location.y += velocity.y;
    }
  }

  void speedUpBullet() { //Make the bullets speedup over time
    velocity.y += acceleration.y;
  }
}
