class ScreenGeo extends Screen {
  PImage map;
  ArrayList<State> states;
  ArrayList<Flight> flights;
  State firstState = null;
  Flight flight;
  boolean printedOnce;

  Widget backBtn;

  // Constructor automatically initializes the map and states
  ScreenGeo() {
    super(ScreenId.Geo);
    map = loadImage("america_map.gif"); // Load the map image
    states = new ArrayList<State>();
    flight = null;
    printedOnce = false;

    // Define cities with manual screen coordinates
    addStates();

    backBtn = addWidget(1150, 30, 100, 50, 255, "Go Back");
  }

  void addStates() {
    states.add(new State("WA", 110, 72));
    states.add(new State("OR", 90, 130));
    states.add(new State("CA", 80, 263));
    states.add(new State("NV", 119, 217));
    states.add(new State("ID", 167, 153));
    states.add(new State("MT", 246, 108));
    states.add(new State("WY", 251, 179));
    states.add(new State("UT", 188, 235));
    states.add(new State("CO", 268, 249));
    states.add(new State("AZ", 168, 321));
    states.add(new State("NM", 252, 330));
    states.add(new State("TX", 349, 387));
    states.add(new State("OK", 383, 316));
    states.add(new State("KS", 366, 263));
    states.add(new State("NE", 355, 212));
    states.add(new State("SD", 347, 161));
    states.add(new State("ND", 349, 106));
    states.add(new State("MN", 427, 117));
    states.add(new State("IA", 438, 204));
    states.add(new State("MO", 452, 272));
    states.add(new State("AR", 452, 331));
    states.add(new State("LA", 455, 373));
    states.add(new State("MS", 494, 356));
    states.add(new State("AL", 537, 355));
    states.add(new State("FL", 630, 422));
    states.add(new State("GA", 589, 358));
    states.add(new State("SC", 627, 330));
    states.add(new State("TN", 504, 304));
    states.add(new State("NC", 658, 300));
    states.add(new State("VA", 634, 262));
    states.add(new State("WV", 604, 252));
    states.add(new State("KY", 567, 256));
    states.add(new State("IL", 500, 242));
    states.add(new State("WI", 486, 166));
    states.add(new State("IN", 541, 232));
    states.add(new State("MI", 546, 173));
    states.add(new State("OH", 577, 228));
    states.add(new State("PA", 647, 199));
    states.add(new State("NY", 679, 131));
    states.add(new State("ME", 730, 104));
    states.add(new State("NH", 716, 132));
    states.add(new State("MA", 724, 152));
    states.add(new State("CT", 712, 167));
    states.add(new State("RI", 727, 163));
    states.add(new State("NJ", 693, 195));
    states.add(new State("DE", 687, 222));
    states.add(new State("MD", 689, 236));
    states.add(new State("VT", 700, 124));
    states.add(new State("AK", 97, 420));
    states.add(new State("HI", 228, 475));
  }

  void draw() {
    background(defaultColor);

    drawWidgets();

    textAlign(LEFT, CENTER);

    //background(255);
    image(map, 0, 0, 800, 500);


    // Draw states
    fill(0);
    for (State state : states) {
      ellipse(state.x, state.y, 8, 8);
    }

    // Draw flight paths
//    stroke(0, 100, 255);
//    strokeWeight(1);
    if (flight != null) {
      line(flight.start.x, flight.start.y, flight.end.x, flight.end.y);
      text ("15 Earliest flights from " + flight.start.name + " to " + flight.end.name, 840, 30);

      ArrayList<ArrayList<Object>> sortFl = new ArrayList<>();

      for (int pri = 0; pri < 563737 - 1; pri ++) {
        FlightEntry data = dataList.get(pri);
        //println(pri + ") Looking for: " + flight.start.name + " " + flight.end.name + " | from table : " +data.originStateABR + " " +data.destStateABR);
        if (data.originStateABR.equals(flight.start.name) && data.destStateABR.equals(flight.end.name) && (data.cancelled != 1)) {
          sortFl.add(new ArrayList<>(Arrays.asList(data.depTime, data.arrTime, data.cancelled, data.departureState, data.arrivalState, data.flNumber, data.flightDate)));
        }
      }
      sortFl.sort((a, b) -> Integer.compare((Integer) a.get(0), (Integer) b.get(0)));

      int textPrYGeo = 50;
      for (int inner = 0; inner < Math.min(15, sortFl.size()); inner++) {
        textSize(16);
        int depTimeGeo =  (Integer) (sortFl.get(inner)).get(0);
        int arrTimeGeo =  (Integer) (sortFl.get(inner)).get(1);
        //int canGeo =  (Integer) (sortFl.get(inner)).get(2);
        String stCiGeo =  ((String) (sortFl.get(inner)).get(3)).split(",")[0];
        String endCiGeo =  ((String) (sortFl.get(inner)).get(4)).split(",")[0];
        String flNumGeo =  (String) (sortFl.get(inner)).get(5);
        String flDateGeo = (String) (sortFl.get(inner)).get(6);

        text(flNumGeo + ") " + flDateGeo.split(" ")[0] + " from " + stCiGeo + " to " + endCiGeo, 820, textPrYGeo);
        if (depTimeGeo < 1000) text ("from " + (int) depTimeGeo/100 + " : " + depTimeGeo%100, 820, textPrYGeo + 15);
        else text ("from " + (Integer.toString(depTimeGeo)).substring(0, 2) + " : " + depTimeGeo%100, 820, textPrYGeo + 15);
        if (arrTimeGeo < 1000) text (" to " + (int) arrTimeGeo/100 + " : " + arrTimeGeo%100, 895, textPrYGeo + 15);
        else text (" to " + (Integer.toString(arrTimeGeo)).substring(0, 2) + " : " + arrTimeGeo%100, 895, textPrYGeo + 15);
        textPrYGeo += 35;
      }
    }
  }


  void mousePressed() {
    if (backBtn.onWidget(mouseX, mouseY)) {
      currentScreen = ScreenId.Filter;
    }

    for (State state : states) {
      if (dist(mouseX, mouseY, state.x, state.y) < 10) {
        if (firstState == null) {
          firstState = state; // Select first city
        } else {
          flight = new Flight(firstState, state); // Create a flight\
          firstState = null; // Reset selection
        }
        break;
      }
    }
  }

  // State class
  class State {
    String name;
    float x, y;

    State(String name, float x, float y) {
      this.name = name;
      this.x = x;
      this.y = y;
    }
  }

  // Flight class
  class Flight {
    State start, end;

    Flight(State start, State end) {
      this.start = start;
      this.end = end;
    }
  }
}
