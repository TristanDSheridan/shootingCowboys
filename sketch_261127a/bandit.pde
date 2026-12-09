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
    shootCD = 0; //Set the shoot cooldown to 0 
    walkingFrame = 1; //Set the initial walking frame to 1 for use with array indexes
    shootSpeed = 45; //Set the initial shooting speed which is checked against the shootCD timer 
    walkToCenter = false; //Set walking to the center to be false so the bandit can move freely
    startShooting = true; //Set startShooting to be true so that it can be set to false only when the bandit walks to center
  }
  
//Function to draw the bandit//
  void drawBandit() {
    if (invinc) { //if the bandit is invincible
      image(banditImageInvinc[walkingFrame], location.x, location.y); //Load the bandit invinc image and cycle through using walkingFrame as a counter
      if (frameCount % 8 == 0) { //Counts each time 8 frames has gone by
        walkingFrame = (walkingFrame + 1) % banditImageInvinc.length; //walkingFrame counts up and resets at the length of the banditImageInvinc array to cycle through indexes above
      }
    } else { //if the bandit is not invincible
      image(banditImage[walkingFrame], location.x, location.y); //load the bandit image and cycle through using walkingFrame as a counter
      if (frameCount % 8 == 0) { //Counts each time 8 frames has gone by
        walkingFrame = (walkingFrame + 1) % banditImage.length; //walkingFrame counts up and resets at the length of the banditImage array to cycle through indexes above
      }
    }
  }

//Function to update the bandit's location
  void moveBandit() {
    if (moveLeft == true) {
      location.x -= velocity.x; //If moving left, change location by minus velocity
    } else if (moveRight == true) {
      location.x += velocity.x; //If moving right, change the location by plus velocity
    }
  }
//Function to check if the bandit has hit the sides of the screen
  void checkBounds() {
    if (location.x - size/2 < 0) { //Sets moveLeft to false and moveRight to true if reaching the left side of the screen
      moveLeft = false;
      moveRight = true;
    } else if (location.x + size/2 > width) { //Sets moveLeft to true and moveRight to false if reaching the right side of the screen
      moveRight = false;
      moveLeft = true;
    }
  }

//Boolean to keep track of if the bandit can shoot 
  boolean shootTimer() {
    if (shootCD > shootSpeed && startShooting == true ) { //If the current timer, "shootCD" is greater than the shootSpeed, and the bandit is not returning to center
      shootCD = 0; //Than reset shootCD so it can count back up
      return true; //return true, meaning the bandit can shoot
    } else //If the current timer is not greater than the shotSpeed
      shootCD++; //keep raising the shootCD timer
    return false; //Return false, meaning the bandit cannot shoot
  }

  //Timer to keep track of the invincibility. Removes invincibility status after a few seconds.
  void invincCooldown() {
    if (invincTimer > 300) { //If the bandit has received invincibility and the timer that started is above 300 loops
      invinc = false; //set invinciblity to false
      invincTimer = 0; //Set the timer back to 0
    } else if (invinc == true) { //If the bandit still has invincibility from being hit
      invincTimer++; //Keep raising the timer
    }
  }

//Function to return the bandit to the center of the screen
  void returnToCenter() {
    if (walkToCenterTimer > 340) { //Looping timer that keeps this code running every 340 loops through draw
      //Create a RNG that decides if the bandit will randomly return to the center of the screen 
      if (randomNumberGenerator == 0) { //If the RNG is 0
        randomNumberGenerator = int(random(2)); //Roll an int from 0 to 1
        walkToCenterTimer = 0; //Set the timer back to 0
      } else if (randomNumberGenerator == 1) { //Else, if the bandit is already at the cetner
        walkToCenterTimer = 0; //reset the timer
        randomNumberGenerator = 0; //make the bandit exit the center
      }
    } else {
      walkToCenterTimer++; //If the timer has not reached above 340, keep raising the timer
    }

    if (randomNumberGenerator == 1) { //If the RNG is set to 1, make the variable which is used on line 116 and below true
      walkToCenter = true; //Make walkToCenter mode true
    } else {
      walkToCenter = false; //Make walktoCenter mode false
    }

    if (invinc == true || walkToCenter == true) { //If the bandit is invincible OR set to walk to the center
      moveLeft = false; //Get rid of both movement instructions
      moveRight = false;
      startShooting = false; //stop shooting
      if (location.x < 200.1) {
        moveRight = true; //If the bandit is on the left side of the screen, make him come to the center
      } else if (location.x > 200) {
        moveLeft = true; //if the bandit is on the right side of the screen, make him come to the center
      }
    } else if (invinc == false && walkToCenter == false) {
      startShooting = true; //Checks to make sure the bandit is not invincible or walking to center before making him shoot again
    }
  }
}
