class Player {

  //Declaration Zone//

  PVector location; //PVector that tracks the player's location
  PVector acceleration; //PVector that tracks the player's movement speed
  float size; //float for the size of the player
  int walkingFrame; //Keeps track of the current walking frame
  boolean moveLeft; //Boolean variable to keep track of if moving left is true
  boolean moveRight;  //Boolean variable to keep track of if moving right is true
  boolean moveUp; //Boolean variable to keep track of if moving up
  boolean moveDown; //Boolean variable to keep track of if moving down
  float health;

  ///////////////////////
  //Constructor:
  Player(float tempX, float tempY) {
    location = new PVector(tempX, tempY); //Initialize the location
    health = 5; //Set player health to 5
    acceleration = new PVector (3, 3); //Initialize the acceleration
    size = 25; //Initialize the size
    moveLeft = false; //Start the left movement as false
    moveRight = false; // Start the right movement as false
  }

  // Function to draw the player character
  void drawPlayer() {
    if (moveLeft || moveRight || moveUp || moveDown) {
      image(playerImage[walkingFrame], location.x, location.y);
      if (frameCount % 10 == 0) {
        walkingFrame = (walkingFrame + 1) % playerImage.length;
      }
    } else {
      image(playerImage[0], location.x, location.y);
    }
  }

  //Function to move the player only when specific keys are pressed
  void movePlayer() {

    PVector direction = new PVector(0, 0); //Temporary PVector to keep track of a standardized to 1 movement system

    //If moving a certain direction, change the direction variables to either be + or - 1.

    if (moveLeft) {
      direction.x -= 1;
    }

    if (moveRight) {
      direction.x += 1;
    }
    if (moveUp) {
      direction.y -= 1;
    }
    if (moveDown) {
      direction.y += 1;
    }

    direction.normalize(); //Normalize the vector so that if moving diagonally, you are not moving faster.
    direction.mult(acceleration.x); //Multiply the normalized direction by the acceleration speed to move at desired speed
    location.add(direction); //Add the accelerated direction move into location.
  }
  //check boundaries
  void checkBounds() {
    location.x = constrain(location.x, 0 + size/2, width - size/2);
    location.y = constrain(location.y, 230, height - size/2);
  }
}
