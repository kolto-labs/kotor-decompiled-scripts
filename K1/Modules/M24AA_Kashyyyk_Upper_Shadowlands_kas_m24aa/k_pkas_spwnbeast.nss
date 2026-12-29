void main() {
	object oKas24_poffice_01 = GetObjectByTag("kas24_poffice_01", 0);
	object oNPC = GetPartyMemberByIndex(0);
	object oMember = GetPartyMemberByIndex(1);
	object oMember2 = GetPartyMemberByIndex(2);
	object oKas24_wraidspwn = GetWaypointByTag("kas24_wraidspwn");
	object oKas24_partymove3 = GetWaypointByTag("kas24_partymove3");
	location lLoc = GetLocation(oKas24_wraidspwn);
	object oKas24_wraid = CreateObject(1, "kas24_wraid", lLoc, 0);
	AssignCommand(oKas24_poffice_01, ActionDoCommand(SetFacingPoint(GetPosition(oKas24_wraid))));
	AssignCommand(oNPC, ClearAllActions());
	AssignCommand(oMember, ClearAllActions());
	AssignCommand(oMember2, ClearAllActions());
	AssignCommand(oNPC, ActionJumpToObject(oKas24_partymove3, 1));
	AssignCommand(oMember, ActionJumpToObject(oKas24_partymove3, 1));
	AssignCommand(oMember2, ActionJumpToObject(oKas24_partymove3, 1));
}
