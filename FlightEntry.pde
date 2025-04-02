class FlightEntry //IGNORE THIS CLASS FOR NOW (ONLY READ DATA/DONE!)
{ 
  // this class should read the data from a csv file and store each line in a separate
  //class the seperate instances of the class can be done in the main 
  
  String airline;
  String flNumber;
  String flightDate;
  String departureState;
  String arrivalState;
  String destinationAirport;
  String originAirport;
  String date;
  String originStateABR;
  String destStateABR;
  int depTime;
  int arrTime;
  int plannedDepTime;
  int plannedArrTime;
  int distanceTraveled;
  int cancelled;
  Table row;
  
  //Constructor of class readingData
  FlightEntry(TableRow row)
  {
    date = row.getString("FL_DATE");
    airline = row.getString("MKT_CARRIER");
    flNumber = row.getString("MKT_CARRIER_FL_NUM");
    flightDate = row.getString("FL_DATE");   // this is an example of how the searching system through rows works you give it the row you want to search through and it will print out its element 
    departureState = row.getString("ORIGIN_CITY_NAME");
    originStateABR = row.getString("ORIGIN_STATE_ABR");
    destStateABR = row.getString("DEST_STATE_ABR");
    arrivalState = row.getString("DEST_CITY_NAME");   
    destinationAirport = row.getString("DEST");
    originAirport = row.getString("ORIGIN");
    distanceTraveled = row.getInt("DISTANCE");
    depTime = row.getInt("DEP_TIME");
    arrTime = row.getInt("ARR_TIME");
    plannedDepTime = row.getInt("CRS_DEP_TIME");
    plannedArrTime = row.getInt("CRS_ARR_TIME");
    cancelled = row.getInt("CANCELLED");
    
  } 
  
  //this method print the flight data to the terminal (for testing!)
  void printData()
  {    
       println(row + "on the date " + flightDate + " a plane from " + departureState + " left for " 
       + arrivalState + " over a total distance of " + distanceTraveled);// just some smaple text

     // this whole thing takes roughly 53.02 secounds to read and print 
     //maybe when  reading the data to classes have a prograss bar on screen with a percentage 
     
     //total of 563737 rows in the table if we use the full csv  
  }
}
