static class GC {
  static boolean mouseAccess = true;
  static boolean mouseReleased = false;
  static boolean mouseStartPressed = false;
  static int mouseWheel = 0;
  
  static void mouseBloked() {mouseAccess = false;}
  static void mouseStartPressed() {mouseStartPressed = true;}
  static void mouseReleased() {mouseReleased = true;}
  static void mouseWheel(int a) {mouseWheel += a;}
 
  static boolean is_mouseWheel() {return mouseWheel != 0;}
  static int get_mouseWheel() {return mouseWheel;}
  static boolean is_mouseAccess() {return mouseAccess;}
  static boolean is_mouseReleased() {return  mouseReleased;}
  static boolean is_mouseStartPressed() {return  mouseStartPressed;}
  
  static void drawClose() {
    mouseReleased = false;
    mouseStartPressed = false;
    mouseAccess = true;
    mouseWheel = 0;
  }
}
