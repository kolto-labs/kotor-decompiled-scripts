void main() {
	effect efVisual = EffectVisualEffect(3005, 0);
	location lLoc = GetLocation(OBJECT_SELF);
	ActionPauseConversation();
	ApplyEffectAtLocation(0, efVisual, lLoc, 0.0);
	DelayCommand(0.5, ApplyEffectAtLocation(0, efVisual, lLoc, 0.0));
	DelayCommand(1.0, ApplyEffectAtLocation(0, efVisual, lLoc, 0.0));
	object oSta_way_wardroid = GetObjectByTag("sta_way_wardroid", 0);
	location lLoc2 = GetLocation(oSta_way_wardroid);
	ApplyEffectAtLocation(2, efVisual, lLoc2, 0.0);
	ActionWait(3.0);
	ActionResumeConversation();
}
