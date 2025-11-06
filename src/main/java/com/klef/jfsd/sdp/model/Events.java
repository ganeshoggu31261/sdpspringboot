package com.klef.jfsd.sdp.model;

import java.time.LocalDateTime;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name="events_table")
public class Events 
{
	@Id
	@GeneratedValue(strategy=GenerationType.IDENTITY)
	@Column(name="eve_id")
	private int id;
	@Column(name="eve_title",nullable=false)
	private String title;
	@Column(name="eve_desc",nullable=false,length=50)
	private String description;
	@Column(name="eve_const",nullable=false)
	private String constituency;
	@Column(name="eve_date")
	private LocalDateTime eventDate;
	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public String getTitle() {
		return title;
	}
	public void setTitle(String title) {
		this.title = title;
	}
	public String getDescription() {
		return description;
	}
	public void setDescription(String description) {
		this.description = description;
	}
	public String getConstituency() {
		return constituency;
	}
	public void setConstituency(String constituency) {
		this.constituency = constituency;
	}
	public LocalDateTime getEventDate() {
		return eventDate;
	}
	public void setEventDate(LocalDateTime eventDate) {
		this.eventDate = eventDate;
	}
	
	
	

}
