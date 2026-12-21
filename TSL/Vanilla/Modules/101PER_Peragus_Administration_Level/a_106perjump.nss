void TravelToHangarBay() {
	SetGlobalBoolean("PER_TURNINTO_T3M4", 1);
	effect efParalyze = EffectCutSceneParalyze();
	object oLeader = GetPartyMemberByIndex(0);
	ApplyEffectToObject(1, efParalyze, oLeader, 4.0);
	StartNewModule("106PER", "", "", "", "", "", "", "");
}

void main() {
	object oT3m4 = GetObjectByTag("t3m4", 0);
	if (GetIsObjectValid(oT3m4)) {
		AurPostString("t3m4 should now be in the party!", 5, 15, 10.0);
		AddAvailableNPCByObject(NPC_T3_M4, oT3m4);
	}
	DelayCommand(0.1, SetGlobalFadeOut(0.0, 0.75, 0.0, 0.0, 0.0));
	DelayCommand(1.0, TravelToHangarBay());
}
