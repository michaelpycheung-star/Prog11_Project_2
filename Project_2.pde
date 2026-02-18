int x = 0; //<>//

void setup() {
  size(300, 300);
}
void draw() {
  background(0);
  fill(255); //white
  circle(x, 150, 100);
  fill(255, 0, 0); //red
  circle(x, 150, 10);
  x = x + 1;
  if ( x > 350 ) {
    x = -50;
  }
  
}
