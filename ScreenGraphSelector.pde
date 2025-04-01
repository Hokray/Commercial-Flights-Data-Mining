class ScreenGraphSelector extends Screen //THIS CLASS CONTAIN THE SCREEN WHERE THE GRAPH SELECTOR IS!
{
  Widget backBtn;
  Widget barGraphSelectBtn;
  
  //Constructor of class ScreenGraphSelector
  ScreenGraphSelector() 
  {
    super(ScreenId.GraphSelector);
    backBtn = addWidget(1150, 30, 100, 50, 255, "Go Back");
    barGraphSelectBtn = addWidget(width/2-150, 400, 300, 100, 255, "Bar Chart", 48);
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
    if (backBtn.onWidget(mouseX, mouseY))
    {
      currentScreen = ScreenId.Menu;
    }
    if (barGraphSelectBtn.onWidget(mouseX, mouseY))
    {
      currentScreen = ScreenId.BarGraph;
      screenInit();
    }
  }
}
