void main() {
	object oK39_way_yuthura = GetObjectByTag("k39_way_yuthura", 0);
	location lLoc = GetLocation(oK39_way_yuthura);
	CreateObject(1, "kor39_yuthura", lLoc, 0);
	ActionPauseConversation();
	ActionResumeConversation();
}
