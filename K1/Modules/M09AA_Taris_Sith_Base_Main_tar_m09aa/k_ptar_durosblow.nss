void main() {
	location lLoc = GetLocation(GetObjectByTag("wp_Duros", 0));
	ApplyEffectAtLocation(0, EffectVisualEffect(3010, 0), lLoc, 0.0);
	CreateObject(64, "plc_burnjunk", lLoc, 0);
	ActionPauseConversation();
	ActionWait(0.7);
	ActionResumeConversation();
}
