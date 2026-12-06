////Declaration Space////
//Locations//
Player playerCharacter; //Create a player character variable.
Tree[] trees = new Tree[4];

//Sprites
PImage treeImage;

/////////////////////////

void setup() {
  size(400, 400); //Set the size of the window

  //Setup Player
  rectMode(CENTER); //Set rectangles to CENTER drawing mode
  playerCharacter = new Player(200, 335); //Initialize the player's character


  //Setup Trees


  treeImage = loadImage("tree stump.png"); //Initialize the tree sprite
  imageMode(CENTER);
  trees[0] = new Tree(180, 100); // Initialize the top-left tree
  trees[1] = new Tree(220, 100); //Initialize the top-Right Tree
  trees[2] = new Tree(150, 280); //Initialize the Bottom-Left Tree
  trees[3] = new Tree(250, 280); //Initialize the Bottom-Right tree

  //Credits://
  //Tree Stump image by ConcernedApe, creator of Stardew Valley.
  //Sprite downloaded from spriters-resource.com: https://www.spriters-resource.com/pc_computer/stardewvalley/asset/88632/
}

void draw() {
  background(31, 164, 70); //Set background to Green

  //Draw each tree using for loop
  for (int i = 0; i < trees.length; i++) {
    trees[i].drawTree();
  }
  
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
