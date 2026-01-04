int stateName(String a) {
  String[] nSt0 = { "0", "none"};
  String[] nSt1 = {"1"};
  String[] nSt2 = {"2", "pressed"};
  String[] nSt2L = {"2l", "pressedleft"};
  String[] nSt2R = {"2r", "pressedright"};
  String[] nSt3 = {"3", "clicked"};
  String[] nSt3L = {"3l", "clickedleft"};
  String[] nSt3R = {"3r", "clickedright"};
  
  a = a.toLowerCase(); 
  
  if(test_contane(nSt0, a)) return 0;
  if(test_contane(nSt1, a)) return 1;
  if(test_contane(nSt2, a)) return 2;
  if(test_contane(nSt2L, a)) return 3;
  if(test_contane(nSt2R, a)) return 4;
  if(test_contane(nSt3, a)) return 5;
  if(test_contane(nSt3L, a)) return 6;
  if(test_contane(nSt3R, a)) return 7;
  
  return -1;
  
}

String stateName(int a) { 
  if(a == 0) return "0";
  if(a == 1) return "1";
  if(a == 2) return "2";
  if(a == 3) return "2L";
  if(a == 4) return "2R";
  if(a == 5) return "3";
  if(a == 6) return "3L";
  if(a == 7) return "3R";
  return "error";
  
}

boolean test_contane(String[] str, String a_con) {
  for (int i = 0; i < str.length; i++) {if (a_con.equals(str[i])) return true;}
  return false;
}

float GCnorm(float n, float a, float b) {
  if (n >= b) return b;
  if (n <= a) return a;
  return n;
} 
