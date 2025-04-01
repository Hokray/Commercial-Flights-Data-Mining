class ScreenMenu extends Screen //THIS CLASS CONTAINS THE SCREEN WHERE THE MENU IS!
{
  Widget graphBtn;
  Widget searchBtn;
  
  //Constructor of class ScreenMenu
  ScreenMenu() 
  {
    super(ScreenId.Menu);
    graphBtn = addWidget(width/5, height/2, 300, 180, 255, "Graphs", 48);
    searchBtn = addWidget(width/7*4, height/2, 300, 180, 255, "Search", 48);
  }
  
  @Override
  void draw()
  {
    background(defaultColor);
    drawWidgets();
    text(screenId.value(), 20, 30);
  }
  
  @Override
  void mousePressed() 
  {
    if (graphBtn.onWidget(mouseX, mouseY)) 
    {
      currentScreen = ScreenId.GraphSelector;
    }
    if (searchBtn.onWidget(mouseX, mouseY))
    {
      currentScreen = ScreenId.Filter;
    }
  }
}
