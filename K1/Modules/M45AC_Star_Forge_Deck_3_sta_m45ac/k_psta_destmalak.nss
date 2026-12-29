void main() {
	object oSta45c_malak = GetObjectByTag("sta45c_malak", 0);
	location lLoc = GetLocation(GetObjectByTag("STA_BAST_JUMP", 0));
	object oSta_bastila = GetObjectByTag("sta_bastila", 0);
	object oNPC = GetPartyMemberByIndex(0);
	object oMember = GetPartyMemberByIndex(1);
	object oMember2 = GetPartyMemberByIndex(2);
	location lLoc2 = GetLocation(GetObjectByTag("STA_SITHJUMP1_WP", 0));
	location lLoc3 = GetLocation(GetObjectByTag("STA_SITHJUMP2_WP", 0));
	location lLoc4 = GetLocation(GetObjectByTag("STA_SITHJUMP3_WP", 0));
	SetLockOrientationInDialog(oNPC, 0);
	SetLockOrientationInDialog(oMember, 0);
	SetLockOrientationInDialog(oMember2, 0);
	SetLockHeadFollowInDialog(oSta_bastila, 0);
	SetGlobalFadeOut(0.1, 1.0, 0.0, 0.0, 0.0);
	object oPC = GetFirstPC();
	AssignCommand(oPC, SetFacing(270.0));
	AssignCommand(oSta_bastila, ClearAllActions());
	DelayCommand(0.5, AssignCommand(oSta_bastila, JumpToLocation(lLoc)));
	SetGlobalFadeIn(1.0, 1.0, 0.0, 0.0, 0.0);
	DestroyObject(oSta45c_malak, 0.0, 0, 0.0);
}
