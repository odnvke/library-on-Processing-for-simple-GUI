class VisualRect {
  float xP, yP, xS, yS;
  
  int stroke_col = color(0);
  int col = color(255);
  float stroke_weight = 1;
  float br_r = 10;
  
  float d = 3;
  
  void setBorderRadius(float a) {br_r = a;}
  
  void setFullBorderRadius() {br_r = min(xS, yS)/2;}
  
  void setHalfBorderRadius() {br_r = min(xS, yS)/4;}
  
  void setRect(float x, float y, float xs, float ys) {
    xP = x; yP = y; xS = xs; yS = ys;
  }
  
  void setRect(float pXYsXY[]) {
    xP = pXYsXY[0]; yP = pXYsXY[1]; xS = pXYsXY[2]; yS = pXYsXY[3];
  }
  
  void draw_rect() {
    stroke(col);
    
    if (br_r == 0 | br_r > min(xS, yS) | br_r < 0) rect(xP, yP, xS, yS);
    
    else if (br_r == min(xS, yS)/2) {
      if(min(xS, yS) == yS) {
        rect(xP+br_r, yP, xS - 2*br_r, yS);
        circle(xP+br_r, yP+br_r, br_r*2);
        circle(xP+xS-br_r, yP+br_r, br_r*2);
      }
      if(min(xS, yS) == xS) {
        rect(xP, yP+br_r, xS, yS - 2*br_r);
        circle(xP+br_r, yP+br_r, br_r*2);
        circle(xP+br_r, yP+yS-br_r, br_r*2);
      }
    }
    
    else {
      rect(xP, yP+br_r, xS, yS - 2*br_r);
      rect(xP+br_r, yP, xS - 2*br_r, yS);
      circle(xP+br_r+d, yP+br_r+d, br_r*2);
      circle(xP+br_r+d, yP+yS-br_r, br_r*2);
      circle(xP+xS-br_r, yP+br_r+d, br_r*2);
      circle(xP+xS-br_r, yP+yS-br_r, br_r*2);  
    }
  }
}
