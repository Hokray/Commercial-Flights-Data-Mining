class ScreenGraphSelector extends Screen
{
  Widget backBtn;
  Widget barGraphSelectBtn;
  Widget otherGraphSelectBtn;
  
  ScreenGraphSelector() {
    super(ScreenId.GraphSelector);
    backBtn = addWidget(1150, 30, 100, 50, 255, "Go Back");
    barGraphSelectBtn = addWidget(width/2-150, 400, 300, 100, 255, "Bar Chart", 48);
    otherGraphSelectBtn = addWidget(width/2-150, 200, 300, 100, 255, "Other Graph", 48);
  }
  
  void draw()
  {
    background(defaultColor);
    drawWidgets();
//    text(screenId.value(), 20, 30);
  }
  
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
  }
}
