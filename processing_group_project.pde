//MAIN METHOD    //CHANGE BACKGROUND TO be an IMAGE!!! download some image find in WWW
import java.util.*;

//another good idea for implementation is that for the graphs, if the mouse is over one of the bar chart for example, it will show some stroke and on the bottom it will tell the full information?

//GLOBAL VARIABLES DECLARATIONS
ArrayList<FlightEntry> dataList = new ArrayList<>();
ArrayList<FlightEntry> filteredList = new ArrayList<>();
PFont stdFont;
PFont headFont;
final int stdFontSize = 18;
final int headFontSize = 48;
Graphs graphBarChartMain;
Graphs graphBarChartFiltered1;
Graphs graphBarChartFiltered2;
int cntNumFl = 0; //Counting the number of flights in total
String userInput = "";  // Stores the typed number
int storedNumber = 0;  // Variable to store the final number entered by the user
boolean firstHalf = true; //for FilteredBarChart!
boolean inputActive = true; // Controls if the input field is active
int boxX = 220;
int boxY = 25;
int boxWidth = 50;
int boxHeight = 40;
ScreenId currentScreen = ScreenId.MENU;   // id if current screen (starts on screen 1 for now) 
boolean showFilteredGraph = false; //for FilteredBarChart
boolean showFilteredGraph2 = false;
final color defaultColor = color(173,216, 230);

ArrayList<Screen> screens;

enum ScreenId {
  MENU (0),
  FILTER (1),
  GRAPH_SELECTOR (2),
  BAR_GRAPH (21);
  
  private int index;   

  ScreenId(int index) {
      this.index = index;
  }

  public int value() { 
      return index; 
  }
}

//setup method (only one call to setup the program!)
void setup()
{
  size(1280, 720);
  stdFont = loadFont("AgencyFB-Bold-18.vlw");
  headFont = loadFont("AgencyFB-Bold-48.vlw");

  // Load the CSV file
  Table table;
  table = loadTable("flights_full.csv", "header");

  cntNumFl = table.getRowCount();
  println(cntNumFl + " total number of rows in table");

  for (TableRow row : table.rows())
  {
    FlightEntry dataProcessor = new FlightEntry(row);
    dataList.add(dataProcessor);
  }
   
  //print data in the terminal
  dataList.get(0).printData();
  
  //create the graphs
  graphBarChartMain = new Graphs(); //bar chart (the only we have for now)
  graphBarChartMain.loadGraphDataMainBarChart(dataList);
  graphBarChartFiltered1 = new Graphs();
  graphBarChartFiltered1.loadGraphDataFiltered(dataList, firstHalf);
  graphBarChartFiltered2 = new Graphs();
  graphBarChartFiltered2.loadGraphDataFiltered(dataList, !firstHalf);
  
  //Create the Search engine
  
  // WE CREATE THE SCREENS AT THE END (for it to work properly!)
  // create the screens
  screens = new ArrayList<Screen>();
  screens.add(new ScreenMenu());
  screens.add(new ScreenBarGraph());
  screens.add(new ScreenFilter());
  screens.add(new ScreenGraphSelector());
}


//MAIN DRAW
void draw() {
  for (Screen screen : screens) {
    if (screen.screenId == currentScreen) {
      screen.draw();
    }
  }
}

//this Method accept input from the user(mouseClick) (MAINLY FOR WIDGET USE!) //also, to change screens!
void mousePressed() {
  for (Screen screen : screens) {
    if (screen.screenId == currentScreen) {
      screen.mousePressed();
      break;
    }
  }
}

// This method receive Keyboard Input from the User (to search a flight!)
void keyPressed() 
{
  if (inputActive) 
  {
    // Only allow numeric characters (0-9)
    if (key >= '0' && key <= '9') 
    {
      userInput += key; // Add the character to the user input
    }
    // Backspace removes the last character
    else if (key == BACKSPACE && userInput.length() > 0)
    {
      userInput = userInput.substring(0, userInput.length() - 1); // Remove last character
    }
    // When Enter is pressed, store the input number
    else if (key == ENTER || key == RETURN) 
    {
      if (userInput.length() > 0) 
      {
        storedNumber = int(userInput); // Convert the string to an integer
        userInput = ""; // Clear the input field after storing the number
      }
    }
  }
}
