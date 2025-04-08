class ScreenGraphSelector extends Screen //THIS CLASS CONTAIN THE SCREEN WHERE THE GRAPH SELECTOR IS!
{
  Widget backBtn;
  Widget barGraphSelectBtn;
  Widget otherGraphSelectBtn;
  Widget anotherGraphSelectBtn;
  
  //Constructor of class ScreenGraphSelector
  ScreenGraphSelector() 
  {
    super(ScreenId.GraphSelector);
    backBtn = addWidget(1150, 30, 100, 50, 255, "Go Back");
    barGraphSelectBtn = addWidget(width/2-150, 300, 300, 100, 255, "Bar Chart", 48);
    otherGraphSelectBtn = addWidget(width/2-150, 50, 300, 100, 255, "Other Graph", 48);
    anotherGraphSelectBtn = addWidget(width/2-150, 550, 300, 100, 255, "Another Graph", 48);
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
    if (otherGraphSelectBtn.onWidget(mouseX, mouseY))
    {
      currentScreen = ScreenId.OtherGraph;
    }
    if (anotherGraphSelectBtn.onWidget(mouseX, mouseY))
    {
      currentScreen = ScreenId.AnotherGraph;
    }
  }
}
