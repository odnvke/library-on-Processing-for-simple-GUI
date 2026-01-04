class Button extends BaseButton implements AllButton {
  Button(String namee,float xp, float yp, float xs, float ys) {
    this.xPos = xp; this.yPos = yp; this.xSize = xs; this.ySize = ys;
    pXYsXY[0] = xPos; pXYsXY[1] = yPos; pXYsXY[2] = xSize; pXYsXY[3] = ySize; 
    name = namee;
  }
  
  Button(String namee,float[] ar) {
    this.xPos = ar[0]; this.yPos = ar[1]; this.xSize = ar[2]; this.ySize = ar[3];
    pXYsXY = ar;
    name = namee;
  }
  
  String getType() {return "Button";}
}
