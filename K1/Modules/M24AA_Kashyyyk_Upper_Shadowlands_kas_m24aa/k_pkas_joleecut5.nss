void main() {
	object oNPC = GetPartyMemberByIndex(0);
	object oMember = GetPartyMemberByIndex(1);
	object oMember2 = GetPartyMemberByIndex(2);
	object oJolee = GetObjectByTag("Jolee", 0);
	object oKas24_joleemove1 = GetWaypointByTag("kas24_joleemove1");
	object oKas24_partymove = GetWaypointByTag("kas24_partymove");
	object oArea = GetArea(OBJECT_SELF);
	MusicBattleStop(oArea);
	DelayCommand(0.1, MusicBackgroundPlay(oArea));
	AssignCommand(oNPC, ClearAllActions());
	AssignCommand(oMember, ClearAllActions());
	AssignCommand(oMember2, ClearAllActions());
	AssignCommand(oJolee, ClearAllActions());
	AssignCommand(oNPC, JumpToObject(oKas24_partymove, 1));
	AssignCommand(oMember, JumpToObject(oKas24_partymove, 1));
	AssignCommand(oMember2, JumpToObject(oKas24_partymove, 1));
	AssignCommand(oJolee, JumpToObject(oKas24_joleemove1, 1));
}
