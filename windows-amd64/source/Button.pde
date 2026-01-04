class Button extends BaseButton {
  Button(String namee,float xp, float yp, float xs, float ys) {
    this.xPos = xp; this.yPos = yp; this.xSize = xs; this.ySize = ys;
    pXYsXY[0] = xPos; pXYsXY[1] = yPos; pXYsXY[2] = xSize; pXYsXY[3] = ySize; 
    name = namee;
  }
}
