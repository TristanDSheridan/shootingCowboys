////Declaration Space////
Player playerCharacter; //Create a player character variable.



/////////////////////////

void setup() {
  size(400, 400); //Set the size of the window
  rectMode(CENTER); //Set rectangles to CENTER drawing mode
  playerCharacter = new Player(200, 300); //Initialize the player's character
}

void draw() {
  background(31, 164, 70); //Set background to Green
  playerCharacter.movePlayer(); //Call function to move player
  playerCharacter.drawPlayer(); //Call function to draw the player
}

void keyPressed() {
  // if the a key is pressed or the LEFT arrowkey, set moveLeft function inside the class to true
  if (key == 'a' || key == 'A' || keyCode == LEFT) {
    playerCharacter.moveLeft = true;
  }

  // if the d key is pressed or the RIGHT arrowkey, set moveRight function inside the class to true
  if (key == 'd' || key == 'D' || keyCode == RIGHT) {
    playerCharacter.moveRight = true;
  }
}


void keyReleased() {
  //if the a key is released or the LEFT arrowkey, set moveLeft function inside the class to false
  if (key == 'a' || key == 'A' || keyCode == LEFT) {
    playerCharacter.moveLeft = false;
  }
  //if the d key is released or the RIGHT arrowkey, set moveRight function inside the class to false
  if (key == 'd' || key == 'D' || keyCode == RIGHT) {
    playerCharacter.moveRight = false;
  }
}
