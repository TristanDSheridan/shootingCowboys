class Bandit {

  //Declaration Zone//

  PVector location; //PVector for Location of the Bandit
  PVector velocity; //PVector for current velocity of the Bandit
  PVector acceleration; //PVector for accelerating the velocity of the Bandit
  float size; //float for the size of the Bandit
  boolean invinc; //Boolean for when the bandit is hit and has invicibility
  float invincTimer; //A timer to keep track of when invicibility ends
  boolean moveLeft; //Boolean variable to keep track of if moving left is true
  boolean moveRight;  //Boolean variable to keep track of if moving right is true
  int walkingFrame; // Keeps track of the current walking frame
  int health; //Float for the Bandit's health value.
  float shootCD; //Cooldown for shooting
  int shootSpeed; //Rate of fire for bullet reset when checked against shootCD
  boolean startShooting; //boolean to keep track of if the bandit should be shooting or not
  boolean walkToCenter; //boolean that tells the bandit to walk to center
  float randomNumberGenerator; //number that will be effected by the random(function) to set walkToCenter to true, randomly
  int walkToCenterTimer; //timer that counts up and once it hits a certain number, it causes the random function for walkToCenter to trigger


  ///////////////////////

  Bandit(float tempX, float tempY) {

    location = new PVector(tempX, tempY); //initialize the initial location
    velocity = new PVector(2, 2); //initialize the speed of movement
    acceleration = new PVector(0.5, 0.5); //initialize the acceleration value
    size = 25; //Initialize the size
    moveLeft = true; //Set moving left to true initially
    moveRight = false; //Set moving right to false initially
    health = 5; // Set Bandit health to 5
    shootCD = 0;
    walkingFrame = 1;
    shootSpeed = 45;
    walkToCenter = false;
    startShooting = true;
  }

  void drawBandit() {
    if (invinc) {
      image(banditImageInvinc[walkingFrame], location.x, location.y);
      if (frameCount % 8 == 0) {
        walkingFrame = (walkingFrame + 1) % banditImageInvinc.length;
      }
    } else {
      image(banditImage[walkingFrame], location.x, location.y);
      if (frameCount % 8 == 0) {
        walkingFrame = (walkingFrame + 1) % banditImage.length;
      }
    }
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
    if (shootCD > shootSpeed && startShooting == true ) {
      shootCD = 0;
      return true;
    } else
      shootCD++;
    return false;
  }

  //Timer to keep track of the invincibility. Removes invincibility status after a few seconds.
  void invincCooldown() {
    if (invincTimer > 300) {
      invinc = false;
      invincTimer = 0;
    } else if (invinc == true) {
      invincTimer++;
    }
  }

  void returnToCenter() {
    if (walkToCenterTimer > 340) {
      if (randomNumberGenerator == 0) {
        randomNumberGenerator = int(random(2));
        walkToCenterTimer = 0;
      } else if (randomNumberGenerator == 1) {
        walkToCenterTimer = 0;
        randomNumberGenerator = 0;
      }
    } else {
      walkToCenterTimer++;
    }

    if (randomNumberGenerator == 1) {
      walkToCenter = true;
    } else {
      walkToCenter = false;
    }

    if (invinc == true || walkToCenter == true) {
      moveLeft = false;
      moveRight = false;
      startShooting = false;
      if (location.x < 200.1) {
        moveRight = true;
      } else if (location.x > 200) {
        moveLeft = true;
      }
    } else if (invinc == false && walkToCenter == false) {
      startShooting = true;
    }
  }
}
