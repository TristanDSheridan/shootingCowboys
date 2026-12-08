class livesCounter {

  PVector location;
  PImage activeImage;
  String user;

  livesCounter(float tempX, float tempY, String tempUser) {

    location = new PVector(tempX, tempY);
    user = tempUser;
  }

  void drawCounter() {
    image(activeImage, location.x, location.y);
  }

  void checkImage() {
    if (user == "Player") {
      activeImage = playerLivesUI[playerCharacter.health];
    } else if (user == "Bandit") {
      activeImage = banditLivesUI[banditCharacter.health];
    }
  }
}
