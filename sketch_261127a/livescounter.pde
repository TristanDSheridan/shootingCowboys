class livesCounter {

  PVector location; //PVector for the location
  PImage activeImage; //Image variable to keep track of which image is currently being displayed
  String user; //user string for use when clarifying if the Player's health value is being used or the bandit's

  livesCounter(float tempX, float tempY, String tempUser) {

    location = new PVector(tempX, tempY); //accept locations and put them into the location PVector
    user = tempUser; //accept a tempUser string and place it within the user variable
  }

//Draw function //
  void drawCounter() {
    image(activeImage, location.x, location.y); //Draw the lives counter on the screen
  }

//Check to see if the current element matches the player/bandit's health
  void checkImage() {
    if (user == "Player") { //If the user of the class is user == player
      activeImage = playerLivesUI[playerCharacter.health]; //Make the image array index match the player's current health number
    } else if (user == "Bandit") { //If the user of the class is user == bandit
      activeImage = banditLivesUI[banditCharacter.health]; //Make the image array index match the Bandit's current health number
    }
  }
}
