// Draw an 3x3 grid
void drawGrid() {
  float cellSize = width / 3.0;

  stroke(0);
  strokeWeight(4);

  // Vertical lines
  line(cellSize, 0, cellSize, height);
  line(2 * cellSize, 0, 2 * cellSize, height);

  // Horizontal lines
  line(0, cellSize, width, cellSize);
  line(0, 2 * cellSize, width, 2 * cellSize);
}

// Draw an X for the computer
void drawXShape(float cx, float cy, float size) {
  float half = size / 2.0;
  stroke(0);
  strokeWeight(6);
  line(cx - half, cy - half, cx + half, cy + half);
  line(cx - half, cy + half, cx + half, cy - half);
}

// Draw an O (circle) for the user
void drawOShape(float cx, float cy, float size) {
  noFill();
  stroke(0);
  strokeWeight(6);
  ellipse(cx, cy, size, size);
}

  
