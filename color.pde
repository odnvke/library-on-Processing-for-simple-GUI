class Color {
  Color(int a, int b) {
    standartColorase(a, b);
  }
  
  Color() {
    standartColorase(0, 0);
  }
  
  int n = 8;
  
  int[] matrix = new int[n];
  
  int colorPalette(int a) {
  float[] rgb2 = new float[4];
    
  float[] rgb = new float[4];  
  
  if (a==0) {rgb[0]=1; rgb[1]=1; rgb[2]=1;}
    else {
      a -= 1;

      if (a%8==0) {rgb2[0]=1; rgb2[1]=0; rgb2[2]=0;}
      if (a%8==1) {rgb2[0]=1; rgb2[1]=0.5; rgb2[2]=0;}
      if (a%8==2) {rgb2[0]=1; rgb2[1]=0; rgb2[2]=0.5;}
      if (a%8==3) {rgb2[0]=1; rgb2[1]=0.5; rgb2[2]=0.5;}
      if (a%8==4) {rgb2[0]=1; rgb2[1]=1; rgb2[2]=0;}
      if (a%8==5) {rgb2[0]=1; rgb2[1]=1; rgb2[2]=0.5;}
      if (a%8==6) {rgb2[0]=1; rgb2[1]=0; rgb2[2]=1;}
      if (a%8==7) {rgb2[0]=1; rgb2[1]=0.5; rgb2[2]=1;}
      
      int i = a/8;

      rgb[0] = rgb2[i%3];
      rgb[1] = rgb2[(1+i)%3];
      rgb[2] = rgb2[(2+i)%3];
    }
  return color(rgb[0],rgb[1],rgb[2]);
  }
  
  void standartColorase(int a, int e) {
    int[] c = new int[n];
    
    if (e == 0) {c[0]=30; c[1]=50; c[2]=100; c[3]=200; c[4]=190; c[5]=200; c[6]=190; c[7]=230;}
    if (e == 1) {c[0]=100; c[1]=120; c[2]=150; c[3]=220; c[4]=200; c[5]=210; c[6]=180; c[7]=150;} 
    
    standartColorase(a, c);
  }
  
  void standartColorase(int a, int[] e) {   

    for(int i = 0; i < n; i++) {
      matrix[i] = color(e[i]*red(a), e[i]*green(a), e[i]*blue(a));
    }
  }
  
  void randomColorase() {
    for(int i = 0; i < n; i++) {
      matrix[i] = color(random(255),random(255),random(255));
    }
  }
    
  
  int[] getList() {return matrix;}
  int getColor(int a) {return matrix[a];}
  
  void setList(int[] a) {matrix = a;}
  void setColor(int col, int i) {matrix[i] = col;}
}
