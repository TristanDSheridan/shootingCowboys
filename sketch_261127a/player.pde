class Player {
  //Declaration Zone
  PVector location; //PVector that tracks the player's location
  PVector acceleration; //PVector that tracks the player's movement
  float size; //float for the size of the player
  color c; //colour for the player (might replace with sprites)
  boolean moveLeft; //Boolean variable to keep track of if moving left is true
  boolean moveRight;  //Boolean variable to keep track of if moving right is true

  //Constructor:
  Player(float tempX, float tempY) {
    location = new PVector(tempX, tempY); //Initialize the location
    acceleration = new PVector (5, 5); //Initialize the acceleration
    size = 50; //Initialize the size
    c = color(0, 200, 255); //Initialize the color
    moveLeft = false; //Start the left movement as false
    moveRight = false; // Start the right movement as false
  }

  // Function to draw the player character
  void drawPlayer() {
    fill(c);
    rect(location.x, location.y, size, size);
  }

  //Function to move the player only when specific keys are pressed
  void movePlayer() {
    if (moveLeft) {
      location.x -= acceleration.x;
    }

    if (moveRight) {
      location.x += acceleration.x;
    }
  }
}
