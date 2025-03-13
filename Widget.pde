class Widget {
  int x_pos;
  int y_pos;
  int width;
  int height;
  color bg_color;
  String text;

  
  Widget(int x_pos, int y_pos, int width, int height, color bg_color) {
    this.x_pos = x_pos;
    this.y_pos = y_pos;
    this.width = width;
    this.height = height;
    this.bg_color = bg_color;
  }
  
  Widget(int x_pos, int y_pos, int width, int height, color bg_color, String text) {
    this(x_pos, y_pos, width, height, bg_color);
    this.text = text;
  }
  
  void draw() {
    fill(bg_color);
    rect(x_pos, y_pos, width, height);
  }
  

}
