//MAIN METHOD    //CHANGE BACKGROUND TO be an IMAGE!!! download some image find in WWW
import java.util.*;

//another good idea for implementation is that for the graphs, if the mouse is over one of the bar chart for example, it will show some stroke and on the bottom it will tell the full information?

//GLOBAL VARIABLES DECLARATIONS
ArrayList<FlightEntry> dataList = new ArrayList<>();
ArrayList<FlightEntry> filteredList = new ArrayList<>();
PFont stdFont;
PFont headFont;
PFont widgetFont;
PImage cursor;
final int stdFontSize = 18;
final int headFontSize = 48;
int cntNumFl = 0; //Counting the number of flights in total
int storedNumber = 0;  // Variable to store the final number entered by the user

final color defaultColor = color(173, 216, 230);

ArrayList<Screen> screens;
ScreenId currentScreen = ScreenId.Menu;   // id if current screen (starts on screen 1 for now)

//Enum which stores the specific ID for each screen
enum ScreenId 
{
  Menu (0),
    Filter (1),
    Geo (11),
    GraphSelector (2),
    BarGraph (21),
    OtherGraph (22),
    AnotherGraph (23);
    

  private int index;


  ScreenId(int index)
  {
      this.index = index;
  }

  public int value() 
  { 
      return index; 

  }
}

//setup method (only one call to setup the program!)
void setup()
{
  long startTime = System.currentTimeMillis();
  size(1280, 720);
  stdFont = loadFont("AgencyFB-Bold-18.vlw");
  headFont = loadFont("AgencyFB-Bold-48.vlw");
  widgetFont = loadFont("Dubai-Medium-48.vlw");
  cursor = loadImage("Cursor.png");

  // Load the CSV file
  Table table;
  table = loadTable("flights_full.csv", "header");

  int cntNumFl = table.getRowCount();
  println(cntNumFl + " total number of rows in table");

  for (TableRow row : table.rows())
  {
    FlightEntry dataProcessor = new FlightEntry(row);
    dataList.add(dataProcessor);
  }

  filteredList = new ArrayList(dataList); // Copy dataList to filteredList (We can filter this down in the Filter screen).

  //print data in the terminal
  dataList.get(0).printData();

  //Create the Search engine

  // WE CREATE THE SCREENS AT THE END (for it to work properly!)
  // create the screens
  screens = new ArrayList<Screen>();
  screens.add(new ScreenMenu());
  screens.add(new ScreenBarGraph());
  screens.add(new ScreenFilter());
  screens.add(new ScreenGeo());
  screens.add(new ScreenGraphSelector());
  screens.add(new ScreenOtherGraph());
  screens.add(new ScreenAnotherGraph());
  long endTime = System.currentTimeMillis();
  println("Loaded in " + (endTime - startTime)/1000.0 + " seconds.");
}


//MAIN DRAW
void draw() 
{
  for (Screen screen : screens) 
  {
    if (screen.screenId == currentScreen) 
    {
      screen.draw();
      break;
    }
  }
  cursor(cursor, 0, 14);
}

//this Method accept input from the user(mouseClick) (MAINLY FOR WIDGET USE!) //also, to change screens!
void mousePressed()
{
  for (Screen screen : screens) 
  {
    if (screen.screenId == currentScreen)
    {
      screen.mousePressed();
      break;
    }
  }
}

// This method receive Keyboard Input from the User (to search a flight!)
void keyPressed() 
{
  for (Screen screen : screens)
  {
    if (screen.screenId == currentScreen) 
    {
      screen.keyPressed();
      break;
    }
  }
}

//this method initiliaze the curren 
void screenInit()
{
  for (Screen screen : screens) 
  {
    if (screen.screenId == currentScreen) 
    {
      screen.init();
      break;
    }
  }
}
