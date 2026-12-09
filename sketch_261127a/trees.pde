class Tree {

  PVector location; //Pvector for the current location
  float size; //float for the size

  Tree (float tempX, float tempY) {
    location = new PVector(tempX, tempY); //Set the locations according to the entered tempX and tempY
    size = 40; //Set the size to 40
  }
  
  //function to draw the tree to the screen
  void drawTree(){
    image(treeImage, location.x, location.y, size, size);
    
  }
}
