
// state
Board board;
boolean gameOver = false;

// tic tac toe setup 
void setup() {
  size(500, 500);            // canvas 500 x 500
  board = new Board();

  println("Tic Tac Toe");
  println("Computer is X, you are O (circles).");
  println("Computer starts.");
  println("Use keys 0–8 to choose a square.");
  println("0 is top-left, 8 is bottom-right.");

  computerTurn();            // computer will always starts with "X"
}

// draw loop 
void draw() {
  background(255);
  drawGrid();      // make sure you have a drawGrid() function somewhere
  board.display();
}

// Handle keyboard input
void keyPressed() {
  if (gameOver) {
    println("The game has ended. Restart the sketch to play again.");
    return;
  }

  // Check that key is between '0' and '8'
  if (key < '0' || key > '8') {
    println("Incorrect key. Press a number key from 0 to 8.");
    return;
  }

  int index = key - '0';       // map '0'..'8' to 0..8

  if (!board.isEmpty(index)) {
    println("That square is already taken. Choose another.");
    return;
  }

  //  User turn (O / circle) 
  board.setCell(index, O);
  println("You (O) played at square " + index + ".");

  int winner = board.checkWinner();
  if (winner == O) {
    println("You (O) have won!");
    gameOver = true;
    return;
  }

  if (board.isFull()) {
    println("No one has won. Board is full.");
    gameOver = true;
    return;
  }

  // Computer turn (X)
  computerTurn();

  // If still not over, report that game is in play
  if (!gameOver) {
    println("The game is still in play.");
  }
}

// Simple computer: play the first empty square as X
void computerTurn() {
  if (gameOver) return;

  int move = -1;
  for (int i = 0; i < 9; i++) {
    if (board.isEmpty(i)) {
      move = i;
      break;
    }
  }

  if (move == -1) {
    // No move possible
    return;
  }

  board.setCell(move, X);
  println("Computer (X) played at square " + move + ".");

  int winner = board.checkWinner();
  if (winner == X) {
    println("Computer (X) has won!");
    gameOver = true;
    return;
  }

  if (board.isFull()) {
    println("No one has won. Board is full.");
    gameOver = true;
  }
}
