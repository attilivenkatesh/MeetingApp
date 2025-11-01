package com.dal.model;

import java.sql.Date;
import java.time.LocalDateTime;

public class ContactsResponse {
	
	private String id;
	public String getId() {
		return id;
	}
	public ContactsResponse(String id, String pname, String cname, String pnumber, String location, String sublocation,
			String action, String active, Date lastupdate) {
		super();
		this.id = id;
		this.pname = pname;
		this.cname = cname;
		this.pnumber = pnumber;
		this.location = location;
		this.sublocation = sublocation;
		this.action = action;
		this.active = active;
		this.lastupdate = lastupdate;
	}
	public void setId(String id) {
		this.id = id;
	}
	public String getPname() {
		return pname;
	}
	public void setPname(String pname) {
		this.pname = pname;
	}
	public String getCname() {
		return cname;
	}
	public void setCname(String cname) {
		this.cname = cname;
	}
	public String getPnumber() {
		return pnumber;
	}
	public void setPnumber(String pnumber) {
		this.pnumber = pnumber;
	}
	public String getLocation() {
		return location;
	}
	public void setLocation(String location) {
		this.location = location;
	}
	public String getSublocation() {
		return sublocation;
	}
	public void setSublocation(String sublocation) {
		this.sublocation = sublocation;
	}
	private String pname;
	private String cname;
	private String pnumber;
	private String location;
	private String sublocation;
	private String action;
	public String getAction() {
		return action;
	}
	public void setAction(String action) {
		this.action = action;
	}
	public String getActive() {
		return active;
	}
	public void setActive(String active) {
		this.active = active;
	}
	public Date getLastupdate() {
		return lastupdate;
	}
	public void setLastupdate(Date lastupdate) {
		this.lastupdate = lastupdate;
	}
	private String active;
	private Date lastupdate;
	
	
	

}
