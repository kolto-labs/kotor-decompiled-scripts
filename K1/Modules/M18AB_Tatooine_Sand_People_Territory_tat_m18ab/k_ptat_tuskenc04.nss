void main() {
	object oNPC = GetPartyMemberByIndex(0);
	object oMember = GetPartyMemberByIndex(1);
	object oMember2 = GetPartyMemberByIndex(2);
	object oNearestTat18_wp_tuskenc = GetNearestObjectByTag("tat18_wp_tuskenc", OBJECT_SELF, 1);
	object object9 = GetNearestObjectByTag("tat18_wp_tuskenc", OBJECT_SELF, 2);
	object object11 = GetNearestObjectByTag("tat18_wp_tuskenc", OBJECT_SELF, 3);
	object oNearestTat18_wp_tuskatk = GetNearestObjectByTag("tat18_wp_tuskatk", OBJECT_SELF, 1);
	location lLoc = GetLocation(oNearestTat18_wp_tuskenc);
	location lLoc2 = GetLocation(object9);
	location lLoc3 = GetLocation(object11);
	switch (GetGlobalNumber("tat_DuneSeaEnc")) {
		case 1:
			SetDialogPlaceableCamera(14);
			break;
		case 2:
			SetDialogPlaceableCamera(16);
			break;
		case 3:
			SetDialogPlaceableCamera(18);
			break;
		case 4:
			SetDialogPlaceableCamera(20);
			break;
	}
	SetPartyLeader(0xFFFFFFFF);
	ActionPauseConversation();
	DelayCommand(2.0, ActionResumeConversation());
	CreateObject(1, "tat18_tusken05", lLoc, 0);
	CreateObject(1, "tat18_tusken05", lLoc2, 0);
	CreateObject(1, "tat18_tusken06", lLoc3, 0);
	AssignCommand(oNPC, JumpToObject(oNearestTat18_wp_tuskatk, 1));
	AssignCommand(oMember, JumpToObject(oNearestTat18_wp_tuskatk, 1));
	AssignCommand(oMember2, JumpToObject(oNearestTat18_wp_tuskatk, 1));
}
