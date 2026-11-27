package de.hwg_lu.bwi420;

import java.util.Vector; // command+shift+o

public class ChatBean {
	
	private String nickname;
    private String avatar;
    
    private Vector<ChatEntry> chatEntries = new Vector<>();  // directly under the other private
    

	public Vector<ChatEntry> getChatEntries() {     //getter and setter
		return chatEntries;
	}
	public void setChatEntries(Vector<ChatEntry> chatEntries) {
		this.chatEntries = chatEntries;
	}
	public String getNickname() {
		return nickname;
	}
	public void setNickname(String nickname) {
		this.nickname = nickname;
	}
	public String getAvatar() {
		return avatar;
	}
	public void setAvatar(String avatar) {
		this.avatar = avatar;
	}

}   


