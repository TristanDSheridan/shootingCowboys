class Bandit {

  //Declaration Zone//

  PVector location; //PVector for Location of the Bandit
  PVector velocity; //PVector for current velocity of the Bandit
  PVector acceleration; //PVector for accelerating the velocity of the Bandit
  float size; //float for the size of the Bandit
  color normalCol; //colour for the Bandit (might replace with sprites)
  color hurtCol; //colour for when the bandit gets hurt and is invincible
  boolean invinc; //Boolean for when the bandit is hit and has invicibility
  float invincTimer; //A timer to keep track of when invicibility ends
  boolean moveLeft; //Boolean variable to keep track of if moving left is true
  boolean moveRight;  //Boolean variable to keep track of if moving right is true
  float health; //Float for the Bandit's health value.
  float shootCD; //Cooldown for shooting


  ///////////////////////

  Bandit(float tempX, float tempY) {

    location = new PVector(tempX, tempY); //initialize the initial location
    velocity = new PVector(2, 2); //initialize the speed of movement
    acceleration = new PVector(0.2, 0.2); //initialize the acceleration value
    normalCol = color(255, 50, 0); //initilize the colour as red
    hurtCol = color(149, 27, 0, 150);
    size = 25; //Initialize the size
    moveLeft = true; //Set moving left to true initially
    moveRight = false; //Set moving right to false initially
    health = 5; // Set Bandit health to 5
    shootCD = 0;
  }

  void drawBandit() {
    if (invinc) {
      fill(hurtCol);
    } else {
      fill(normalCol);
    }
    rect(location.x, location.y, size, size);
  }


  void moveBandit() {
    if (moveLeft == true) {
      location.x -= velocity.x;
    } else if (moveRight == true) {
      location.x += velocity.x;
    }
  }

  void checkBounds() {
    if (location.x - size/2 < 0) {
      moveLeft = false;
      moveRight = true;
    } else if (location.x + size/2 > width) {
      moveRight = false;
      moveLeft = true;
    }
  }

  boolean shootTimer() {
    if (shootCD > 45 ) {
      shootCD = 0;
      return true;
    } else
      shootCD++;
    return false;
  }

  //Timer to keep track of the invincibility. Removes invincibility status after a few seconds.
  void invincCooldown() {
    if (invincTimer > 240) {
      invinc = false;
      invincTimer = 0;
    } else {
      invincTimer++;
    }
  }
}
