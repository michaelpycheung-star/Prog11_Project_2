
float scannerY = 0;

void setup() {
  size(800, 600);
  background(0);
}

void draw() {

  fill(0, 30);
  rect(0, 0, width, height);
  
  drawStaticGrid();
  drawRobotTarget();
  drawDataColumns();
  drawMovingScanner();
}


void drawStaticGrid() {
  stroke(0, 50, 0); // Dim green
  for (int i = 0; i < width; i = i + 40) {
    line(i, 0, i, height); // Vertical lines
  }
  for (int j = 0; j < height; j = j + 40) {
    line(0, j, width, j); // Horizontal lines
  }
}


void drawRobotTarget() {
  noFill();
  strokeWeight(2);
  
  
  stroke(0, 255, 100);
  ellipse(mouseX, mouseY, 60, 60);
  
  
  line(mouseX - 40, mouseY, mouseX + 40, mouseY);
  line(mouseX, mouseY - 40, mouseX, mouseY + 40);
  
  
  if (mouseX > width/2) {
    stroke(255, 0, 0); // Turn Red on the right side of the screen
    text("TARGET_SIGHTED", mouseX + 40, mouseY - 40);
  }
}


void drawDataColumns() {
  fill(0, 255, 150, 150);
  noStroke();
  
  for (int i = 0; i < 10; i = i + 1) {
    
    float barHeight = random(10, 100);
    rect(20, 50 + (i * 20), barHeight, 15);
  }
}


void drawMovingScanner() {
  stroke(255, 255, 255, 100);
  line(0, scannerY, width, scannerY);
  
  scannerY = scannerY + 5;
  if (scannerY > height) {
    scannerY = 0;
  }
}
