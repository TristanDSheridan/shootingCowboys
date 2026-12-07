class Tree {

  PVector location;
  float size;

  Tree (float tempX, float tempY) {
    location = new PVector(tempX, tempY);
    size = 40;
  }
  
  void drawTree(){
    image(treeImage, location.x, location.y, size, size);
    
  }
}
