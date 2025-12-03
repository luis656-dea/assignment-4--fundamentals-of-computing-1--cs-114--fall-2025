class Board {
  int[] cells = new int[9];   // 0..8

  Board() {
    reset();
  }

  void reset() {
    for (int i = 0; i < 9; i++) {
      cells[i] = EMPTY;
    }
  }

  boolean isEmpty(int index) {
    return cells[index] == EMPTY;
  }

  void setCell(int index, int value) {
    cells[index] = value;
  }

  int getCell(int index) {
    return cells[index];
  }

  boolean isFull() {
    for (int i = 0; i < 9; i++) {
      if (cells[i] == EMPTY) return false;
    }
    return true;
  }

  // Return EMPTY if no winner, or X / O if there is a winner
  int checkWinner() {
    int[][] lines = {
      {0, 1, 2},
      {3, 4, 5},
      {6, 7, 8},
      {0, 3, 6},
      {1, 4, 7},
      {2, 5, 8},
      {0, 4, 8},
      {2, 4, 6}
    };

    for (int i = 0; i < lines.length; i++) {
      int a = lines[i][0];
      int b = lines[i][1];
      int c = lines[i][2];

      if (cells[a] != EMPTY &&
          cells[a] == cells[b] &&
          cells[b] == cells[c]) {
        return cells[a];
      }
    }
    return EMPTY;
  }

  // Draw Xs and Os on the board
  void display() {
    float cellSize = width / 3.0;

    for (int row = 0; row < 3; row++) {
      for (int col = 0; col < 3; col++) {
        int index = row * 3 + col;
        float cx = col * cellSize + cellSize / 2.0;
        float cy = row * cellSize + cellSize / 2.0;
        float size = cellSize * 0.6;

        if (cells[index] == X) {
          drawXShape(cx, cy, size);
        } else if (cells[index] == O) {
          drawOShape(cx, cy, size);
        }
      }
    }
  }
}


  
