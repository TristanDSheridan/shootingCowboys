class Tree {

  PVector location;

  Tree (float tempX, float tempY) {
    location = new PVector(tempX, tempY);
  }
  
  void drawTree(){
    image(treeImage, location.x, location.y);
    
  }
}
