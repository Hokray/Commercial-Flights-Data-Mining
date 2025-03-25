//MAIN METHOD    //CHANGE BACKGROUND TO be an IMAGE!!! download some image find in WWW
import java.util.*;

//another good idea for implementation is that for the graphs, if the mouse is over one of the bar chart for example, it will show some stroke and on the bottom it will tell the full information?

//GLOBAL VARIABLES DECLARATIONS
Table table;
ArrayList<readingData> dataList = new ArrayList<>();
ArrayList<readingData> filteredList = new ArrayList<>();
PFont stdFont;
PFont headFont;
final int stdFontSize = 18;
final int headFontSize = 48;
Graphs graphBarChartMain;
Graphs graphBarChartFiltered1;
Graphs graphBarChartFiltered2;
FilterSystem generalSearch;
Screen screenGraph;
Screen screenSearch;
Screen screenMain;
int cntNumFl = 0; //Counting the number of flights in total
int pages = 0;    //Pages to show the information
String userInput = "";  // Stores the typed number
int storedNumber = 0;  // Variable to store the final number entered by the user
boolean firstHalf = true; //for FilteredBarChart!
boolean inputActive = true; // Controls if the input field is active
int boxX = 220;
int boxY = 25;
int boxWidth = 50;
int boxHeight = 40;
int currentScreen = 0;   // id if current screen (starts on screen 1 for now) 
boolean showFilteredGraph = false; //for FilteredBarChart
boolean showFilteredGraph2 = false;

ArrayList<ScreenGeneric> screens;

ScreenGeneric menuScreen;
ScreenGeneric barGraphScreen;

//setup method (only one call to setup the program!)
void setup()
{
  size(1280, 720);
  stdFont = loadFont("AgencyFB-Bold-18.vlw");
  headFont = loadFont("AgencyFB-Bold-48.vlw");

  // Load the CSV file
  table = loadTable("flights_full.csv", "header");

  cntNumFl = table.getRowCount();
  println(cntNumFl + " total number of rows in table");

  for (TableRow row : table.rows())
  {
    readingData dataProcessor = new readingData(row);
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
  generalSearch = new FilterSystem();
  
  // WE CREATE THE SCREENS AT THE END (for it to work properly!)
  // create the screens
  screenMain = new Screen(1, color(173,216, 230)); //Menu Screen
  screenSearch = new Screen(2, color(173,216, 230)); //Filter System Screen
  screenGraph = new Screen(3, color(173,216, 230)); //Graphs Screen
  
  screens = new ArrayList<ScreenGeneric>();
  menuScreen = new MenuScreen();
  barGraphScreen = new BarGraphScreen();
  screens.add(menuScreen);
  screens.add(barGraphScreen);
}


//MAIN DRAW
void draw()
{
  switch (currentScreen) {
  case 0:
    menuScreen.draw();
    break;
  case 1:
    barGraphScreen.draw();
    break;
  case 2:
    screenSearch.draw();
    break;
  case 3:
    screenGraph.draw();
    break;
  }
}


//this Method accept input from the user(mouseClick) (MAINLY FOR WIDGET USE!) //also, to change screens!
void mousePressed() 
{
   switch (currentScreen) {
  case 0:
    menuScreen.mousePressed();
    break;
  case 1:
    barGraphScreen.mousePressed();
    break;
  case 2:
    screenSearch.draw();
    break;
  case 3:
    screenGraph.draw();
    break;
  }
  //if (screenMain.widgets.get(0).onWidget(mouseX, mouseY) && currentScreen == 1) 
  //{
  //  currentScreen = 3;
  //}
  //if (screenMain.widgets.get(1).onWidget(mouseX, mouseY) && currentScreen == 1)
  //{
  //  currentScreen = 2;
  //}
  //if (screenSearch.widgets.get(0).onWidget(mouseX, mouseY) && currentScreen == 2)
  //{
  //  currentScreen = 1;
  //}
  //if (screenGraph.widgets.get(0).onWidget(mouseX, mouseY) && currentScreen == 3)
  //{
  //  currentScreen = 1;
  //}
  //if (screenGraph.widgets.get(1).onWidget(mouseX, mouseY) && currentScreen == 3)
  //{
  //  showFilteredGraph = !showFilteredGraph;
  //}
  // if (screenGraph.widgets.get(2).onWidget(mouseX, mouseY) && currentScreen == 3)
  //{
  //  showFilteredGraph2 = !showFilteredGraph2;
  //}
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
