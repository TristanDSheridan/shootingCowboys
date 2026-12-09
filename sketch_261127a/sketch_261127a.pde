////Declaration Space////
//Game States//
boolean gameOver;
PImage youLose;
boolean youWin;
PImage congrats;

//Sprites//
Tree[] trees = new Tree[4];
PImage treeImage;

//Controls//
PImage controls;
int showControlsTimer;

//Background//
PImage backgroundImage;

//Player//
Player playerCharacter; //Create a player character variable.
PImage[] playerImage;
PImage[] playerLivesUI;
livesCounter playerLives;

//Bandit//
Bandit banditCharacter;
PImage[] banditImage;
PImage[] banditImageInvinc;
PImage[] banditLivesUI;
livesCounter banditLives;

//Bullets//
ArrayList<Bullet> allyBullets = new ArrayList<Bullet>();
ArrayList<Bullet> banditBullets = new ArrayList<Bullet>();

/////////////////////////

void setup() {
  size(400, 400); //Set the size of the window

  //Setup game state
  gameOver = false;
  youWin = false;

  //Setup Player //
  rectMode(CENTER); //Set rectangles to CENTER drawing mode
  playerCharacter = new Player(200, 335); //Initialize the player's character
  playerImage = new PImage[7];
  playerImage[0] = loadImage("playeridle.png");
  for (int i = 1; i < playerImage.length; i++) {
    playerImage[i] = loadImage("playerwalk" + (i) + ".png");
  }

  //Setup player & bandit lives ui //
  playerLivesUI = new PImage[6];
  banditLivesUI = new PImage[6];
  for (int i = 0; i < playerLivesUI.length; i++) {
    playerLivesUI[i] = loadImage("X" + (i) + ".png");
    banditLivesUI[i] = loadImage("BX" + (i) + ".png");
  }
  playerLives = new livesCounter(50, 370, "Player");
  banditLives = new livesCounter(50, 20, "Bandit");

  //Setup Bandit
  banditCharacter = new Bandit(200, 50); //Initialize the enemy bandit.
  banditImage = new PImage[7];
  banditImage[0] = loadImage("banditidle.png");
  banditImageInvinc = new PImage[7];
  banditImageInvinc[0] = loadImage("banditInvincIdle.png");
  for (int i = 1; i < banditImage.length; i++) {
    banditImage[i] = loadImage("banditwalk" + (i) + ".png");
    banditImageInvinc[i] = loadImage("banditInvincWalk" + (i) + ".png");
  }

  //Setup control scheme image //
  controls = loadImage("wasd.png");

  //Setup Trees
  treeImage = loadImage("tree stump.png"); //Initialize the tree sprite
  imageMode(CENTER); //Make images set location at the center.
  trees[0] = new Tree(180, 100); // Initialize the top-left tree
  trees[1] = new Tree(220, 100); //Initialize the top-Right Tree
  trees[2] = new Tree(150, 280); //Initialize the Bottom-Left Tree
  trees[3] = new Tree(250, 280); //Initialize the Bottom-Right tree

  //Setup Background
  backgroundImage = loadImage("background.png"); //Initalize the background

  // Setup Win / Lose screens //
  youLose = loadImage("youLose.png");
  congrats = loadImage("youWin.png");

  //Credits://
  //Tree Stump image by ConcernedApe, creator of Stardew Valley.
  //Sprite downloaded from spriters-resource.com: https://www.spriters-resource.com/pc_computer/stardewvalley/asset/88632/

  //Cowboy sprites by Square for game: Live-A-Live.
  //Sprites downloaded from spriters-resource.com: https://www.spriters-resource.com/nintendo_switch/livealive/asset/179993/

  //Background created by me using Dungeondraft by Megasploot:
  //https://dungeondraft.net
}

void draw() {

  if (gameOver == true) {
    fill(200);
    rect(width/2, height/2, 300, 300);
    image(youLose, width/2, height/2);
  } else if ( youWin == true) {
    fill(200);
    rect(width/2, height/2, 300, 300);
    image(congrats, width/2, height/2);
  } else {

    drawBackground1();

    //Draw each tree using for loop//
    for (int i = 0; i < trees.length; i++) {
      trees[i].drawTree();
    }

    //Player//
    showControls();
    playerCharacter.movePlayer(); //Call function to move player
    playerCharacter.drawPlayer(); //Call function to draw the player
    playerCharacter.checkBounds(); //Makes sure the player cannot leave the screen
    allyBulletMechanics(); //Handle all the shooting mechanics
    playerLives.checkImage();
    playerLives.drawCounter();

    //Bandit//
    banditCharacter.returnToCenter(); //Return the bandit to center if hit or a random variable tells it to
    banditCharacter.moveBandit(); //Call function to move the Bandit
    banditCharacter.drawBandit(); //Call function to draw the Bandit
    banditCharacter.checkBounds(); //Makes sure the bandit cannot leave the screen
    banditCharacter.invincCooldown(); //
    enemyBulletMechanics();
    banditLives.checkImage();
    banditLives.drawCounter();
  }
  if (banditCharacter.health <= 0) {
    youWin = true;
  }

  if (playerCharacter.health <= 0) {
    gameOver = true;
  }
}


void keyPressed() {

  // Movement //

  // if the a key is pressed or the LEFT arrowkey, set moveLeft function inside the class to true
  if (key == 'a' || key == 'A' || keyCode == LEFT) {
    playerCharacter.moveLeft = true;
  }

  // if the d key is pressed or the RIGHT arrowkey, set moveRight function inside the class to true
  if (key == 'd' || key == 'D' || keyCode == RIGHT) {
    playerCharacter.moveRight = true;
  }

  // if the w key is pressed or the UP arrowkey, set moveUP function inside the player class to true
  if (key == 'w' || key == 'W' || keyCode == UP) {
    playerCharacter.moveUp = true;
  }

  // if the s key is pressed or the DOWN arrowkey, set moveDown function inside the player class to true
  if (key == 's' || key == 'S' || keyCode == DOWN) {
    playerCharacter.moveDown = true;
  }

  // Shooting //
  // if the spacebar is pressed & the size of the bullets arraylist is less than 3,
  // add a bullet to the arraylist at the player's location.
  //This ensures more than 3 bullets cannot occupy the screen at a time.
  if (key == ' ' && allyBullets.size() < 3) {
    allyBullets.add(new Bullet(playerCharacter.location.x, playerCharacter.location.y));
  }


  //Restart the game //
  if ((key == 'r' || key == 'R') && (gameOver || youWin)) {
    gameOver = false;
    youWin = false;
    banditCharacter.health = 5;
    playerCharacter.health = 5;
    playerCharacter = new Player(200, 335); //Remake the player's character
    banditCharacter = new Bandit(200, 50); //Remakle the Bandit
    allyBullets = new ArrayList<Bullet>();
    banditBullets = new ArrayList<Bullet>();
  }
}


void keyReleased() {

  // Movement //

  //if the a key is released or the LEFT arrowkey, set moveLeft function inside the class to false
  if (key == 'a' || key == 'A' || keyCode == LEFT) {
    playerCharacter.moveLeft = false;
  }
  //if the d key is released or the RIGHT arrowkey, set moveRight function inside the class to false
  if (key == 'd' || key == 'D' || keyCode == RIGHT) {
    playerCharacter.moveRight = false;
  }

  // if the w key is released or the UP arrowkey, set moveUP function inside the player class to false
  if (key == 'w' || key == 'W' || keyCode == UP) {
    playerCharacter.moveUp = false;
  }

  // if the s key is released or the DOWN arrowkey, set moveDown function inside the player class to false
  if (key == 's' || key == 'S' || keyCode == DOWN) {
    playerCharacter.moveDown = false;
  }
}

void drawBackground1() {
  image(backgroundImage, width/2, height/2);
}

void showControls() {
  if (showControlsTimer < 240) {
    image(controls, playerCharacter.location.x, playerCharacter.location.y);
    showControlsTimer++;
  }
}


//Ally bullet mechanics//
//Loop through every bullet with int i
void allyBulletMechanics() {
  for (int i = 0; i < allyBullets.size(); i++) {
    Bullet b = allyBullets.get(i); //Make Bullet b hold the value of the current bullet from the arraylist
    b.allyBulletChecker = true; //Make it so the bullets go up.
    b.drawBullet(); // Call the function to draw the current bullet
    b.moveBullet(); //Call the function to move the current bullet
    b.speedUpBullet(); //Call the function to speedup the current bullet

    // If the bullet leaves the screen, remove it from the arraylist
    if (b.location.y < 0) {
      allyBullets.remove(b);
    }

    //If the bullet hits the bandit, remove the bullet and the bandit's health lowers.
    float distanceBanditxBullet = dist(b.location.x, b.location.y, banditCharacter.location.x, banditCharacter.location.y);
    if (distanceBanditxBullet < b.size.y + banditCharacter.size) {
      allyBullets.remove(b);
      if (banditCharacter.invinc == false) {
        banditCharacter.health -= 1;
        banditCharacter.velocity.add(banditCharacter.acceleration);
        banditCharacter.shootSpeed -= 10;
        banditCharacter.invinc = true;
      }
    }

    //Loop through each index of the array trees with i2
    for (int i2 = 0; i2 < trees.length; i2++) {

      //Make a float to calculate the distance between the current bullet's location (b) and the current tree's (i2)-
      // -location in the loop.
      float distanceTreexBullet = dist(b.location.x, b.location.y, trees[i2].location.x, trees[i2].location.y);

      //If the distance is less than the size of the current bullet and tree, remove the bullet.
      if (distanceTreexBullet < b.size.y + trees[i2].size/2) {
        allyBullets.remove(b);
      }
    }
  }
}

void enemyBulletMechanics() {
  if (banditCharacter.shootTimer() == true) {
    banditBullets.add(new Bullet(banditCharacter.location.x, banditCharacter.location.y));
  }
  for (int i = 0; i < banditBullets.size(); i++) {
    Bullet bb = banditBullets.get(i);
    bb.moveBullet();
    bb.drawBullet();
    bb.speedUpBullet();

    //Loop through each index of the array trees with i2
    for (int i2 = 0; i2 < trees.length; i2++) {

      //Make a float to calculate the distance between the current bullet's location (b) and the current tree's (i2)-
      // -location in the loop.
      float distanceTreexBanditBullet = dist(bb.location.x, bb.location.y, trees[i2].location.x, trees[i2].location.y);

      //If the distance is less than the size of the current bullet and tree, remove the bullet.
      if (distanceTreexBanditBullet < bb.size.y + trees[i2].size/2) {
        banditBullets.remove(bb);
      }
    }
    //Remove the bullets if they reach the bottom of the screen
    if (bb.location.y > height) {
      banditBullets.remove(bb);
    }
    //If the bullet hits the player, remove the bullet and the player's health lowers.
    float distancePlayerxBullet = dist(bb.location.x, bb.location.y, playerCharacter.location.x, playerCharacter.location.y);
    if (distancePlayerxBullet < bb.size.y + playerCharacter.size/2) {
      banditBullets.remove(bb);
      playerCharacter.health -= 1;
    }
  }
}
