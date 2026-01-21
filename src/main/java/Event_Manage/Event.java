package Event_Manage;

public class Event {
	
	private int eventID;
	private String eventTitle;
	private String eventType;
	private String bookingDate;
	private String eventDuration;
	private int attendanceCount;
	private String location;
	private double budgetRange;
	private String eventDescription;
	private String eventStatus;
	
	public Event(int eventID, String eventTitle, String eventType, String bookingDate, String eventDuration,
			int attendanceCount, String location, double budgetRange, String eventDescription, String eventStatus) {
		this.eventID = eventID;
		this.eventTitle = eventTitle;
		this.eventType = eventType;
		this.bookingDate = bookingDate;
		this.eventDuration = eventDuration;
		this.attendanceCount = attendanceCount;
		this.location = location;
		this.budgetRange = budgetRange;
		this.eventDescription = eventDescription;
		this.eventStatus = eventStatus;
	}

	public int getEventID() {
		return eventID;
	}


	public String getEventTitle() {
		return eventTitle;
	}

	public String getEventType() {
		return eventType;
	}

	public String getBookingDate() {
		return bookingDate;
	}


	public String getEventDuration() {
		return eventDuration;
	}


	public int getAttendanceCount() {
		return attendanceCount;
	}

	public String getLocation() {
		return location;
	}


	public double getBudgetRange() {
		return budgetRange;
	}

	public String getEventDescription() {
		return eventDescription;
	}

	public String getEventStatus() {
		return eventStatus;
	}	

}
