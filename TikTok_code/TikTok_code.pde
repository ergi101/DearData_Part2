
DayPhone[] days = new DayPhone[100];

String[] monthNames = {
  "September", "October", "November", "December"
};

int[] daysInMonth = {30, 31, 30, 9};

// September 1 is assumed to be a Monday
int[] startDay = {0, 2, 5, 0};

int currentMonth = 0;

float[] screenTime = {
  2.5, 1, 3.5, 2, 4, 5.5, 3, 1.5, 2.5, 3,
  0.5, 2, 4.5, 6, 3.5, 2, 1, 2.5, 3, 4,
  5, 2.5, 1.5, 3.5, 2, 1, 3, 3.5, 2, 1,
  2.5, 3, 4, 1, 1, 3.5, 3, 4.5, 3.5, 7,
  2, 5.5, 2, 1.5, 1, 2.5, 2.5, 2, 2.5, 3,
  3.5, 4, 3, 0.5, 3.5, 1, 2.5, 0.5, 2.5, 1.5,
  3, 6.5, 2.5, 3.5, 1, 2, 3.5, 2.5, 3, 2.5,
  1.5, 3, 1.5, 4.5, 2, 0.5, 2.5, 3.5, 2, 3.5,
  2.5, 4, 3, 2.5, 1.5, 3.5, 3, 4.5, 2, 3,
  3, 3, 3, 2.5, 2, 1.5, 2, 3, 4.5, 3.5
};

void setup() {
  size(963, 729);

  // Create one DayPhone object for every day
  for (int i = 0; i < 100; i++) {
    days[i] = new DayPhone(i + 1, screenTime[i]);
  }

  textFont(createFont("Arial", 14));
}

void draw() {
  background(246, 245, 235);

  // Main title
  fill(35);
  textAlign(CENTER);
  textSize(28);
  text("My TikTok Screen Time", width/2, 45);

  textSize(14);
  fill(100);
  text("100 days of daily screen time", width/2, 73);

  drawCalendar();
  drawButton();
}

void drawCalendar() {

  // Month name
  fill(35);
  textAlign(CENTER);
  textSize(24);
  text(monthNames[currentMonth], width/2, 123);

  // Monthly comparison
  if (currentMonth > 0) {
    float difference =
      getMonthlyAverage(currentMonth) -
      getMonthlyAverage(currentMonth - 1);

    if (difference < 0) {
      fill(55, 145, 105);
      text("↓ Average decreased by " +
        nf(abs(difference), 1, 2) + " hours", width/2, 150);

    } else if (difference > 0) {
      fill(200, 85, 65);
      text("↑ Average increased by " +
        nf(difference, 1, 2) + " hours", width/2, 150);

    } else {
      fill(100);
      text("Average stayed the same", width/2, 150);
    }
  }

  // Weekday headings
  String[] weekdays = {
    "MON", "TUE", "WED", "THU", "FRI", "SAT", "SUN"
  };

  textAlign(CENTER, CENTER);
  textSize(13);
  fill(75);

  for (int i = 0; i < 7; i++) {
    text(weekdays[i], 61 + i * 130, 169);
  }

  // Find the first day of the selected month
  int firstDay = 0;

  for (int m = 0; m < currentMonth; m++) {
    firstDay += daysInMonth[m];
  }

  // Draw each calendar day
  for (int d = 0; d < daysInMonth[currentMonth]; d++) {

    int position = startDay[currentMonth] + d;

    int column = position % 7;
    int row = position / 7;

    int x = 11 + column * 130;

    // Calendar starts below the weekday headings
    int y = 190 + row * 86;

    days[firstDay + d].display(x, y);
  }

  // Monthly average
  fill(35);
  textAlign(RIGHT);
  textSize(14);

  text("Monthly average: " +
    nf(getMonthlyAverage(currentMonth), 1, 2) +
    " hours", 942, 638);
}

float getMonthlyAverage(int month) {

  int firstDay = 0;

  for (int m = 0; m < month; m++) {
    firstDay += daysInMonth[m];
  }

  float total = 0;

  for (int d = 0; d < daysInMonth[month]; d++) {
    total += days[firstDay + d].hours;
  }

  return total / daysInMonth[month];
}

void drawButton() {

  rectMode(CENTER);

  noStroke();
  fill(40, 130, 100);
  rect(width/2, 693, 190, 46, 10);

  fill(255);
  textAlign(CENTER, CENTER);
  textSize(15);

  if (currentMonth < 3) {
    text("Next Month  →", width/2, 693);
  } else {
    text("End of Data", width/2, 693);
  }

  rectMode(CORNER);
}

void mousePressed() {

  if (mouseX > width/2 - 95 &&
      mouseX < width/2 + 95 &&
      mouseY > 670 &&
      mouseY < 716) {

    if (currentMonth < 3) {
      currentMonth++;
    }
  }
}


// DAYPHONE CLASS

class DayPhone {

  int date;
  float hours;

  DayPhone(int date, float hours) {
    this.date = date;
    this.hours = hours;
  }

  void display(int x, int y) {

    // Calendar cell
    rectMode(CORNER);
    stroke(210);
    strokeWeight(1);
    fill(255);
    rect(x, y, 100, 82, 7);

    // Date number
    fill(45);
    textAlign(CENTER, CENTER);
    textSize(12);
    text(date, x + 50, y + 12);

    // Phone outline
    stroke(45);
    strokeWeight(2);
    noFill();
    rectMode(CENTER);
    rect(x + 50, y + 49, 43, 57, 7);

    // Battery outline
    rectMode(CORNER);

    float batteryX = x + 38;
    float batteryY = y + 27;
    float batteryWidth = 24;
    float batteryHeight = 38;

    stroke(45);
    strokeWeight(1.5);
    noFill();
    rect(batteryX, batteryY,
      batteryWidth, batteryHeight, 3);

    // Battery cap
    fill(45);
    noStroke();
    rect(x + 45, batteryY - 4, 10, 4, 1);

    // Battery colour changes from green to red
    color green = color(55, 175, 95);
    color red = color(225, 55, 55);

    color batteryColour =
      lerpColor(green, red, hours / 7.0);

    // Battery fill height
    float fillHeight = map(hours, 0, 7, 0, 32);

    noStroke();
    fill(batteryColour);

    rect(
      batteryX + 2,
      batteryY + batteryHeight - 2 - fillHeight,
      20,
      fillHeight
    );

    // Screen time inside battery
    fill(35);
    textAlign(CENTER, CENTER);
    textSize(9);
    text(nf(hours, 1, 1) + "h", x + 50, y + 49);

    rectMode(CORNER);
  }
}
