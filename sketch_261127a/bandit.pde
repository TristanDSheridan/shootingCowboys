class Bandit {

  //Declaration Zone//

  PVector location; //PVector for Location of the Bandit
  PVector velocity; //PVector for current velocity of the Bandit
  PVector acceleration; //PVector for accelerating the velocity of the Bandit
  float size; //float for the size of the Bandit
  color c; //colour for the Bandit (might replace with sprites)
  boolean moveLeft; //Boolean variable to keep track of if moving left is true
  boolean moveRight;  //Boolean variable to keep track of if moving right is true
  boolean moveUp; //Boolean variable to keep track of if moving up
  boolean moveDown; //Boolean variable to keep track of if moving down
  

  ///////////////////////

  Bandit(float tempX, float tempY) {

    location = new PVector(tempX, tempY); //initialize the initial location 
    velocity = new PVector(3, 3); //initialize the speed of movement
    acceleration = new PVector(0.2, 0.2); //initialize the acceleration value 
    c = color(255, 50, 0); //initilize the colour as red
    size = 25; //Initialize the size
  }


  void drawBandit() {
    fill(c);
    rect(location.x, location.y, size, size);
  }
}
