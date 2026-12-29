void main() {
	object oEntering = GetEnteringObject();
	if (!GetIsPartyLeader(oEntering)) {
		return;
	}
	if ((GetGlobalNumber("601DAN_Battle_Mili") == 0) || (GetGlobalNumber("601DAN_Battle_Mili") == 4)) {
	}
	else {
		AurPostString(("Value of 601DAN_Battle_Mili: " + IntToString(GetGlobalNumber("601DAN_Battle_Mili"))), 5, 18, 10.0);
		SetGlobalFadeOut(0.0, 1.0, 0.0, 0.0, 0.0);
		SetFadeUntilScript();
		object oWP_E_NPC1 = GetObjectByTag("WP_E_NPC1", 0);
		object oWP_E_NPC2 = GetObjectByTag("WP_E_NPC2", 0);
		object oWP_E_NPC3 = GetObjectByTag("WP_E_NPC3", 0);
		object oNPC = GetPartyMemberByIndex(0);
		object oMember = GetPartyMemberByIndex(1);
		object oMember2 = GetPartyMemberByIndex(2);
		if (GetIsObjectValid(oNPC)) {
			AssignCommand(oNPC, ClearAllActions());
			AssignCommand(oNPC, ActionJumpToLocation(GetLocation(oWP_E_NPC1)));
		}
		if (GetIsObjectValid(oMember)) {
			AssignCommand(oMember, ClearAllActions());
			AssignCommand(oMember, ActionJumpToLocation(GetLocation(oWP_E_NPC2)));
		}
		if (GetIsObjectValid(oMember2)) {
			AssignCommand(oMember2, ClearAllActions());
			AssignCommand(oMember2, ActionJumpToLocation(GetLocation(oWP_E_NPC3)));
		}
		SetGlobalFadeIn(0.0, 1.0, 0.0, 0.0, 0.0);
		DelayCommand(0.1, AssignCommand(GetFirstPC(), ClearAllActions()));
		DelayCommand(0.1, AssignCommand(GetFirstPC(), ActionBarkString(128414)));
	}
}
