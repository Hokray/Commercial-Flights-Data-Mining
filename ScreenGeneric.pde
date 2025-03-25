class ScreenGeneric {
  int screenId;
  ArrayList<Widget> widgets;
  
  void draw() {}
  
  void mousePressed() {}
  
  ScreenGeneric(int screenId) {
    this.screenId = screenId;
    this.widgets = new ArrayList<Widget>();
  }
  
  void addWidget(int x, int y, int width, int height, color widgetColor, String label) 
  {
    widgets.add(new Widget(x, y, width, height, widgetColor, label));
  }
  
  void drawWidgets() {
    for (int i = 0; i < widgets.size(); i++)
    {
      Widget aWidget = (Widget) widgets.get(i);
      aWidget.draw();
    }
  }
  
}
