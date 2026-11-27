package de.hwg_lu.bwi420;

import java.time.LocalTime;
import java.time.format.DateTimeFormatter;

public class ChatEntry {
	

	    String nickname;
	    String text;
	    public String getNickname() {
			return nickname;
		}
		public void setNickname(String nickname) {
			this.nickname = nickname;
		}
		public String getText() {
			return text;
		}
		public void setText(String text) {
			this.text = text;
		}
		public boolean isLoud() {
			return loud;
		}
		public void setLoud(boolean loud) {
			this.loud = loud;
		}
		boolean loud;
		

		public String getDateTime() {

			return DateTimeFormatter.ofPattern("HH:mm").format(LocalTime.now());
		}

		
		
		public ChatEntry(String nickname, String text, boolean loud) {
			
			this.nickname = nickname; //constructor
			this.text = text;
			this.loud = loud;
		}

}
	


