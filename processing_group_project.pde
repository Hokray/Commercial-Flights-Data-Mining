//MAIN METHOD    //CHANGE BACKGROUND TO be an IMAGE!!! download some image find in WWW
import java.util.*;

//another good idea for implementation is that for the graphs, if the mouse is over one of the bar chart for example, it will show some stroke and on the bottom it will tell the full information?

//GLOBAL VARIABLES DECLARATIONS
Table table;
ArrayList<readingData> dataList = new ArrayList<>();
PFont stdFont;
Graphs graphBarChartMain;
Graphs graphBarChartFiltered1;
Graphs graphBarChartFiltered2;
FilterSystem generalSearch;
GeoFilter geoFilterPic;
Screen screenMain;
Screen screenSearch;
Screen screenGraph;
Screen screenGraphBar;
Screen screenGeoFilter; //!
int cntNumFl = 0; //Counting the number of flights in total
int pages = 0;    //Pages to show the information
String userInput = "";  // Stores the typed number
boolean inputActive = true; // Controls if the input field is active
int storedNumber = 0;  // Variable to store the final number entered by the user
int boxX = 220;
boolean firstHalf = true; //for FilteredBarChart!
int boxY = 25;
int boxWidth = 50;
int boxHeight = 40;
int currentScreen = 1;   // id if current screen (starts on screen 1 for now) 
boolean showFilteredGraph = false; //for FilteredBarChart
boolean showFilteredGraph2 = false;


//setup method (only one call to setup the program!)
void setup()
{
  size(1280, 720); // WINDOW SIZE(definite!)
  stdFont = loadFont("AgencyFB-Bold-18.vlw");

  // Load the CSV file
  table = loadTable("flights_full.csv", "header");

  cntNumFl = table.getRowCount();
  println(cntNumFl + " total number of rows in table");

  for (TableRow row : table.rows()) //not really sure what this means just copied it from the processig webpage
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
  geoFilterPic = new GeoFilter();
  
  // WE CREATE THE SCREENS AT THE END (for it to work properly!)
  // create the screens
  screenMain = new Screen(1, color(173,216, 230)); //Menu Screen
  screenSearch = new Screen(2, color(173,216, 230)); //Filter System Screen
  screenGraph = new Screen(3, color(173,216, 230)); //Graphs Selector Screen
  screenGraphBar = new Screen(31, color(173,216, 230)); //Barchart Screen
  screenGeoFilter = new Screen(4, color(173,216, 230)); //Geo Filter (with a map)
 
}

//MAIN DRAW
void draw()
{
  switch(currentScreen) {
    case 1:
      screenMain.draw();
      break;
      case 2:
      screenSearch.draw();
      break;
      case 3:
      screenGraph.draw();
      break;
      case 31:
      screenGraphBar.draw();
      break;
      case 4:
      //geoFilterPic.mousePressed();
      geoFilterPic.draw();
      break;
  }
}

//this Method accept input from the user(mouseClick) (MAINLY FOR WIDGET USE!) //also, to change screens!
void mousePressed() 
{
  // Check if the mouse is inside the rectangle
  if (mouseX > boxX && mouseX < boxX + boxWidth && mouseY > boxY && mouseY < boxY + boxHeight) 
  {
    inputActive = true; // Activate input when clicked inside the box
  } else
  {
    inputActive = false; // Deactivate input if click is outside the box
  }
  if (screenMain.widgets.get(0).onWidget(mouseX, mouseY) && currentScreen == 1) 
  {
    currentScreen = 3;
  }
  if (screenMain.widgets.get(1).onWidget(mouseX, mouseY) && currentScreen == 1)
  {
    currentScreen = 2;
  }
  if (screenSearch.widgets.get(0).onWidget(mouseX, mouseY) && currentScreen == 2)
  {
    currentScreen = 1;
  }
  if (screenSearch.widgets.get(1).onWidget(mouseX, mouseY) && currentScreen == 2)
  {
    currentScreen = 4;
  }
  if (screenGraph.widgets.get(0).onWidget(mouseX, mouseY) && currentScreen == 4)
  {
    currentScreen = 2;
  }
  if (screenGraph.widgets.get(0).onWidget(mouseX, mouseY) && currentScreen == 3)
  {
    currentScreen = 1;
  }
  if (screenGraph.widgets.get(1).onWidget(mouseX, mouseY) && currentScreen == 3)
  {
    currentScreen = 31;
  }
  if (screenGraphBar.widgets.get(0).onWidget(mouseX, mouseY) && currentScreen == 31)
  {
    currentScreen = 3;
  }
  if (screenGraphBar.widgets.get(1).onWidget(mouseX, mouseY) && currentScreen == 31)
  {
    showFilteredGraph = true;
    showFilteredGraph2 = false;
  }
   if (screenGraphBar.widgets.get(2).onWidget(mouseX, mouseY) && currentScreen == 31)
  {
    showFilteredGraph = false;
    showFilteredGraph2 = true;
  }
    if (screenGraphBar.widgets.get(3).onWidget(mouseX, mouseY) && currentScreen == 31)
  {
    showFilteredGraph = false;
    showFilteredGraph2 = false;
  }
  if (currentScreen == 4  && !screenGraphBar.widgets.get(0).onWidget(mouseX, mouseY) && !screenGraphBar.widgets.get(1).onWidget(mouseX, mouseY) ){
    geoFilterPic.mousePressedGeo();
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
