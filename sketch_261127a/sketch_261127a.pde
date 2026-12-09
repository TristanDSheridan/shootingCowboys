////Declaration Space////
//Game States//
boolean gameOver; //Boolean that keeps track of if the game has been lost
PImage youLose; //variable that holds the "you lose" image
boolean youWin; //Boolean that keeps track of if the game has been won
PImage congrats; //variable that holds the "you win" image

//Sprites//
Tree[] trees = new Tree[4]; //Array of tree objects
PImage treeImage; //variable that holds the tree image

//Controls//
PImage controls; //variable that holds the control scheme image
int showControlsTimer; //timer that keeps track of how long the control scheme image stays on screen

//Background//
PImage backgroundImage; //Variable that holds the background image

//Player//
Player playerCharacter; //Create a player character variable.
PImage[] playerImage; //array that holds the player's character sprites
PImage[] playerLivesUI; //array that holds the player lives sprites
livesCounter playerLives; //player lives object of the lives counter, to be used for the player

//Bandit//
Bandit banditCharacter; //Create the bandit character varaible.
PImage[] banditImage; //array that holds the bandit's character sprites
PImage[] banditImageInvinc; //array that holds the bandit's character sprites when invincible
PImage[] banditLivesUI; //array that holds the bandit lives sprites
livesCounter banditLives; //bandit lives object of the lives counter, to be used for the bandit

//Bullets//
ArrayList<Bullet> allyBullets = new ArrayList<Bullet>(); //Create an array list of type Bullet for the player's bullets
ArrayList<Bullet> banditBullets = new ArrayList<Bullet>(); //Create an array list of type Bullet for the bandit's bullets

/////////////////////////

void setup() {
  size(400, 400); //Set the size of the window

  //Setup game state
  gameOver = false; //set gameOver to be intially false
  youWin = false; //set youWin to be initially false

  //Setup Player //
  rectMode(CENTER); //Set rectangles to CENTER drawing mode
  playerCharacter = new Player(200, 335); //Initialize the player's character
  playerImage = new PImage[7]; //Load the playerImage array with 7 blank array slots
  playerImage[0] = loadImage("playeridle.png"); //Assign the first index of playerImage with the idle pose
  for (int i = 1; i < playerImage.length; i++) { //Assign the rest of the indexes with walking frames using a for loop.
    playerImage[i] = loadImage("playerwalk" + (i) + ".png");
  }

  //Setup player & bandit lives ui //
  playerLivesUI = new PImage[6]; //Create 6 slots in an array for the playerLives visual element
  banditLivesUI = new PImage[6]; //Create 6 slots in an array for the banditLives visual element
  for (int i = 0; i < playerLivesUI.length; i++) { //load each element with their respective images, cycling through with i
    playerLivesUI[i] = loadImage("X" + (i) + ".png");
    banditLivesUI[i] = loadImage("BX" + (i) + ".png");
  }
  playerLives = new livesCounter(50, 370, "Player"); //Create the actual playerLives functionality
  banditLives = new livesCounter(50, 20, "Bandit"); //Create the actual banditLives functionality

  //Setup Bandit
  banditCharacter = new Bandit(200, 50); //Initialize the enemy bandit.
  banditImage = new PImage[7]; // load the array banditImage to hold 7 PImages for normal status
  banditImage[0] = loadImage("banditidle.png"); //Set the first index to be the idle pose
  banditImageInvinc = new PImage[7]; //load the array banditImageInvinc to hold 7 PImages for invincible status
  banditImageInvinc[0] = loadImage("banditInvincIdle.png"); //Set the first index to be the invincible idle pose
  for (int i = 1; i < banditImage.length; i++) { //Loop through each index and set them to their respective images
    banditImage[i] = loadImage("banditwalk" + (i) + ".png");
    banditImageInvinc[i] = loadImage("banditInvincWalk" + (i) + ".png");
  }

  //Setup control scheme image //
  controls = loadImage("wasd.png"); //Load the wasd.png into the controls varaible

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
  youLose = loadImage("youLose.png"); //Load the youLose image into the youLose variable.
  congrats = loadImage("youWin.png"); //Load the youWin image into the congrats variable.

  //Credits://
  //Tree Stump image by ConcernedApe, creator of Stardew Valley.
  //Sprite downloaded from spriters-resource.com: https://www.spriters-resource.com/pc_computer/stardewvalley/asset/88632/

  //Cowboy sprites by Square for game: Live-A-Live.
  //Sprites downloaded from spriters-resource.com: https://www.spriters-resource.com/nintendo_switch/livealive/asset/179993/

  //Background created by me using Dungeondraft by Megasploot:
  //https://dungeondraft.net
}

void draw() {
  //If gameOver is true, display the game over screen //
  if (gameOver == true) {
    fill(200); //Grey
    rect(width/2, height/2, 300, 300); //Rectangle that covers most of the screen
    image(youLose, width/2, height/2); //Display the youLose image on top of the box
  }
  // If youWin is true, display the win screen //
  else if ( youWin == true) {
    fill(200); //Grey
    rect(width/2, height/2, 300, 300); //Rectangle that covers most of the screen
    image(congrats, width/2, height/2); //Display the youWin image on top of the box.
  }
  // Otherwise, continue the game loop //
  else {

    drawBackground1(); //function to draw the background

    //Draw each tree using for loop//
    for (int i = 0; i < trees.length; i++) {
      trees[i].drawTree();
    }

    //Player Load Area//
    showControls(); //Call the function to display the movement controls
    playerCharacter.movePlayer(); //Call function to move player
    playerCharacter.drawPlayer(); //Call function to draw the player
    playerCharacter.checkBounds(); //Function that makes sure the player cannot leave the screen
    allyBulletMechanics(); //Function which handle all the ally bullet mechanics
    playerLives.checkImage(); //Function that checks if the playerLives ui element needs updating
    playerLives.drawCounter(); //Function that draws the updated playerLives ui element

    //Bandit Load Area//
    banditCharacter.returnToCenter(); //Return the bandit to center if hit or if randomly told to
    banditCharacter.moveBandit(); //Call function to move the Bandit
    banditCharacter.drawBandit(); //Call function to draw the Bandit
    banditCharacter.checkBounds(); //Makes sure the bandit cannot leave the screen
    banditCharacter.invincCooldown(); //Runs the bandit's invincibility cooldown mechanic
    enemyBulletMechanics(); //Handles the bullets for the Bandit
    banditLives.checkImage(); //Function that checks if the banditLives ui element needs updating
    banditLives.drawCounter(); //Function that draws the updated banditLives ui element
  }

  //Check to see if the bandit has been defeated (health <= 0)
  if (banditCharacter.health <= 0) {
    youWin = true;
  }

  //Check to see if the player has been defeated (health <= 0)
  if (playerCharacter.health <= 0) {
    gameOver = true;
  }
}


void keyPressed() {

  // Player Movement //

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


  //Restart the game with r, but only if the game has been lost/won //
  if ((key == 'r' || key == 'R') && (gameOver || youWin)) {
    gameOver = false; //Set the gameOver state back to false
    youWin = false; //Set the win state back to false
    banditCharacter.health = 5; //Set the bandit's health back to 5
    playerCharacter.health = 5; //Set the player's health back to 5
    playerCharacter = new Player(200, 335); //Remake the player's character
    banditCharacter = new Bandit(200, 50); //Remakle the Bandit
    allyBullets = new ArrayList<Bullet>(); //Remake the ally bullet arraylist to remove existing bullets
    banditBullets = new ArrayList<Bullet>(); //Remake the bandit bullet array list to remove existing bullets
  }
}


void keyReleased() {

  // Player Movement //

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

//Function that draws the background image
void drawBackground1() {
  image(backgroundImage, width/2, height/2);
}

//Function that makes the control scheme appear while the timer is still less than a few seconds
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

    //If the bullet hits the bandit, remove the bullet.
    float distanceBanditxBullet = dist(b.location.x, b.location.y, banditCharacter.location.x, banditCharacter.location.y);
    if (distanceBanditxBullet < b.size.y + banditCharacter.size) {
      allyBullets.remove(b);
      //If the bandit is hit and he is not already invincible, remove a health point, add more speed to his movement, -
      //-make him shoot more often and set his invincible status to true.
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

//Enemy bullet mechanics //
//Loop through every bullet with int i
void enemyBulletMechanics() {

  //If the shoot timer has reset, shoot (create) a new bullet
  if (banditCharacter.shootTimer() == true) {
    banditBullets.add(new Bullet(banditCharacter.location.x, banditCharacter.location.y));
  }
  for (int i = 0; i < banditBullets.size(); i++) {
    Bullet bb = banditBullets.get(i); //Make bb carry the value of the current bullet in banditBullets array
    bb.moveBullet(); //Move the current bullet
    bb.drawBullet(); //Draw the current bullet
    bb.speedUpBullet(); //Speed the current bullet up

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
