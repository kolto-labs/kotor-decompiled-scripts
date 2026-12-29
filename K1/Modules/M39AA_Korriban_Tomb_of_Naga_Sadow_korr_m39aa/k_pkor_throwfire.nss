void main() {
	ActionPauseConversation();
	object oPC = GetFirstPC();
	AssignCommand(oPC, ActionPlayAnimation(117, 1.0, 2.0));
	effect efVisual = EffectVisualEffect(3010, 0);
	object oK39_way_grenade = GetObjectByTag("k39_way_grenade", 0);
	location lLoc = GetLocation(oK39_way_grenade);
	DelayCommand(1.0, ApplyEffectAtLocation(1, efVisual, lLoc, 2.0));
	object oK39_way_gascloud = GetObjectByTag("k39_way_gascloud", 0);
	location lLoc2 = GetLocation(oK39_way_gascloud);
	CreateObject(64, "k39_plc_gascloud", lLoc2, 0);
	object oK39_way_gasclou1 = GetObjectByTag("k39_way_gasclou1", 0);
	location lLoc3 = GetLocation(oK39_way_gasclou1);
	CreateObject(64, "k39_plc_gascloud", lLoc3, 0);
	object oK39_way_gasclou2 = GetObjectByTag("k39_way_gasclou2", 0);
	location lLoc4 = GetLocation(oK39_way_gasclou2);
	CreateObject(64, "k39_plc_gascloud", lLoc4, 0);
	ActionWait(2.0);
	ActionResumeConversation();
}
