package com.klef.jfsd.sdp.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.klef.jfsd.sdp.model.Events;

public interface EventRepository extends JpaRepository<Events, Integer> {

}
