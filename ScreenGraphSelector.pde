class ScreenGraphSelector extends Screen
{
  Widget backBtn;
  Widget barGraphSelectBtn;
  
  ScreenGraphSelector() {
    super(ScreenId.GRAPH_SELECTOR);
    backBtn = addWidget(1150, 30, 100, 50, 255, "Go Back");
    barGraphSelectBtn = addWidget(400, 400, 300, 100, 255, "Bar Chart");
  }
  
  void draw()
  {
    background(defaultColor);
    drawWidgets();
    text(screenId.value(), 20, 30);
  }
  
  void mousePressed()
  {
    if (backBtn.onWidget(mouseX, mouseY))
    {
      currentScreen = ScreenId.MENU;
    }
    if (barGraphSelectBtn.onWidget(mouseX, mouseY))
    {
      currentScreen = ScreenId.BAR_GRAPH;
    }
  }
}
