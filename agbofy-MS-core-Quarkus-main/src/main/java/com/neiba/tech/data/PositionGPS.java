package com.neiba.tech.data;


import java.io.Serializable;

/**
 * ### PositionGPS
 *
 * 	time: DateTime (Date du tracking)
 * 	alt : Double (Altitude)
 * 	lat : Double (Latitude)
 * 	lng : Double (Logitude)
 */
public class PositionGPS implements Serializable {

        private String time;
        private Double alt;
        private Double lat;
        private Double lng;

        public PositionGPS() {
        }

        public PositionGPS(String time, Double alt, Double lat, Double lng) {
            this.time = time;
            this.alt = alt;
            this.lat = lat;
            this.lng = lng;
        }

        public String getTime() {
            return time;
        }

        public Double getAlt() {
            return alt;
        }

        public Double getLat() {
            return lat;
        }

        public Double getLng() {
            return lng;
        }

        public void setTime(String time) {
            this.time = time;
        }

        public void setAlt(Double alt) {
            this.alt = alt;
        }

        public void setLat(Double lat) {
            this.lat = lat;
        }

        public void setLng(Double lng) {
            this.lng = lng;
        }


}
