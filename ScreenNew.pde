abstract class ScreenNew {
  ScreenId screenId;
  ArrayList<Widget> widgets;
  Widget changeButton;
  int screen_id;
  color screen_bc;
  float initialSizeText = 16;

  //Constructor of class Screen
  ScreenNew(int screen_id, color screen_bc)
  {
    this.screen_id = screen_id;
    this.screen_bc = screen_bc;
    widgets = new ArrayList(); //arraylist of widgets (buttons)
    //add buttons which changes the screen (**HERE YOU CAN ADD MORE WIDGETS**!)
    if (screen_id == 2 || screen_id == 3 || screen_id == 31 || screen_id == 4) //Search and Graphs screen
    {
      addWidget(1150, 30, 100, 50, 255, "Go Back");
    }
    if (screen_id == 1) //MENU SCREEN
    {
      addWidget(250, 250, 150, 100, 255, "Graphs");
      addWidget(750, 250, 150, 100, 255, "Search");
    }
    if (screen_id == 2) //Search Screen
    {
      addWidget(1150, 130, 100, 50, 255, "Geo Filter");
    }
    if (screen_id == 3) //graphs selection screen
    {
      addWidget(400, 400, 300, 100, 255, "Bar Chart");
    }
    if (screen_id == 31) //graphs screen
    {
      addWidget(200, 600, 300, 100, 255, "First Half Of the Month");
      addWidget(800, 600, 300, 100, 255, "Final Half Of the Month");
      addWidget(500, 600, 300, 100, 255, "Whole Month");
    }

  }



  //Draw method for class Screen
  void draw()
  {
    int currentScreen = 4;
    if (currentScreen == screen_id) background(screen_bc);
    //This block of code show the Search Engine (moved to FilterSystem!)
    if (currentScreen == 2)
    {
      generalSearch.draw();
    }
    
    if (currentScreen == 4) {
      //geoFilterPic = new GeoFilter();
      geoFilterPic.draw();
    }
    
    if (currentScreen == screen_id)
    {
      //      background(screen_bc);
      for (int i = 0; i<widgets.size(); i++)
      {
        Widget aWidget = (Widget) widgets.get(i);
        aWidget.draw();
      }
      text(screen_id, 20, 30);
    }
  }
  




  //this method add more widgets to the ArrayList widgets!
  void addWidget(int x, int y, int width, int height, color widgetColor, String label)
  {
    widgets.add(new Widget(x, y, width, height, widgetColor, label));
  }
}
