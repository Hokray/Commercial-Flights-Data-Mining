class Screen //REVIEW CLASS SCREEN
{
  ArrayList<Widget> widgets;
  Widget changeButton;
  int screen_id;
  color screen_bc;
  float initialSizeText = 16;
  
  //Constructor of class Screen
  Screen(int screen_id, color screen_bc) 
  {
    this.screen_id = screen_id;
    this.screen_bc = screen_bc;
    widgets = new ArrayList(); //arraylist of widgets (buttons)
    //add buttons which changes the screen (**HERE YOU CAN ADD MORE WIDGETS**!)
    if (screen_id == 2 || screen_id == 3) //Search and Graphs screen 
    {
      addWidget(1150, 30, 100, 50, 255, "Go Back");
      if (screen_id == 3) //graphs screen
      {
        addWidget(200, 600, 300, 100, 255, "First Half Of the Month");
        //addWidget(400, 600, 60, 50, 255, "Afternoon");
        //addWidget(600, 600, 60, 50, 255, "Evening");
        addWidget(800, 600, 300, 100, 255, "Final Half Of the Month");
      }
        
    }
  }
  
  //Draw method for class Screen
  void draw() 
  {
     if (currentScreen == screen_id) 
     {
      background(screen_bc);
      for (int i = 0; i<widgets.size(); i++)
      {
        Widget aWidget = (Widget) widgets.get(i);
        aWidget.draw();
      }
      text(screen_id, 20, 30);
     }
     
    //This block of code show the Search Engine (moved to FilterSystem!) 
    if (currentScreen == 2) 
    { 
      generalSearch.draw(); 
    }
  }
  
  
  //this method add more widgets to the ArrayList widgets!
  void addWidget(int x, int y, int width, int height, color widgetColor, String label) 
  {
    widgets.add(new Widget(x, y, width, height, widgetColor, label));
  }
  
  
  
}
