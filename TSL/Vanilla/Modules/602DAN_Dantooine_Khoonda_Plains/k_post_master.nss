void main() {
	SetGlobalFadeOut(0.0, 1.0, 0.0, 0.0, 0.0);
	SetFadeUntilScript();
	SetPartyLeader(0xFFFFFFFF);
	object oPC = GetFirstPC();
	object oNPC = GetPartyMemberByIndex(1);
	object oMember = GetPartyMemberByIndex(2);
	if (GetGlobalNumber("601DAN_Battle_Mili") < 4) {
		AssignCommand(oPC, ClearAllActions());
		DelayCommand(1.0, AssignCommand(oPC, ActionJumpToLocation(GetLocation(GetObjectByTag("From_Battle_PC", 0)))));
		if (GetIsObjectValid(oNPC)) {
			AssignCommand(oNPC, ClearAllActions());
			DelayCommand(1.0, AssignCommand(oNPC, ActionJumpToLocation(GetLocation(GetObjectByTag("From_Battle_NPC1", 0)))));
		}
		if (GetIsObjectValid(oMember)) {
			AssignCommand(oMember, ClearAllActions());
			DelayCommand(1.0, AssignCommand(oMember, ActionJumpToLocation(GetLocation(GetObjectByTag("From_Battle_NPC2", 0)))));
		}
	}
	SetGlobalFadeIn(1.0, 1.0, 0.0, 0.0, 0.0);
}
