package arrays;

public class EscapeGame{

    static void escapeGame() {
        Scanner sc = new Scanner(System.in);

        char[][] maze = { { 'S', '.', '.', '#' }, { '#', '.', '#', '.' }, { '.', '.', '.', 'E' } };

        int playerRow = 0;
        int playerCol = 0;

        while (true) {

            for (int i = 0; i < maze.length; i++) {
                for (int j = 0; j < maze[i].length; j++) {

                    if (i == playerRow && j == playerCol)
                        System.out.print("P ");
                    else
                        System.out.print(maze[i][j] + " ");
                }
                System.out.println();
            }

            System.out.println("Move: U-Up D-Down L-Left R-Right");

            char move = sc.next().toUpperCase().charAt(0);

            int newRow = playerRow;
            int newCol = playerCol;

            if (move == 'U')
                newRow--;
            else if (move == 'D')
                newRow++;
            else if (move == 'L')
                newCol--;
            else if (move == 'R')
                newCol++;

            // Boundary check
            if (newRow < 0 || newRow >= maze.length || newCol < 0 || newCol >= maze[0].length) {
                System.out.println("You hit the boundary!");
                continue;
            }

            // Wall check
            if (maze[newRow][newCol] == '#') {
                System.out.println("Wall! Can't move there.");
                continue;
            }

            // Exit check
            if (maze[newRow][newCol] == 'E') {
                System.out.println("🎉 Congratulations! You escaped the maze!");
                break;
            }

            playerRow = newRow;
            playerCol = newCol;
        }

        sc.close();
    }

    public static void main(String[] args) {
        escapeGame();

    }
}