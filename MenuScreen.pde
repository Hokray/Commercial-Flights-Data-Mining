class MenuScreen extends ScreenGeneric {
  
  MenuScreen() {
    super(0);
    addWidget(250, 250, 150, 100, 255, "Graphs");
    addWidget(750, 250, 150, 100, 255, "Search");
  }
  
  void draw() {
    background(0);
    drawWidgets();
    text(screenId, 20, 30);
  }
  
  void mousePressed() {
    if (widgets.get(0).onWidget(mouseX, mouseY)) 
    {
      currentScreen = 1;
    }
    if (widgets.get(1).onWidget(mouseX, mouseY))
    {
      currentScreen = 2;
    }
  }
}
