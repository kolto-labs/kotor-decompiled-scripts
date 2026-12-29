void main() {
	int nParam1 = GetScriptParameter(1);
	location lLoc = GetLocation(GetObjectByTag(("wp_pc_death" + IntToString(nParam1)), 0));
	AssignCommand(GetFirstPC(), ActionJumpToLocation(lLoc));
	CreateObject(64, "darkforce", lLoc, 0);
	lLoc = GetLocation(GetObjectByTag(("wp_death_invis" + IntToString(nParam1)), 0));
	AssignCommand(GetObjectByTag("pc_death", 0), ActionJumpToLocation(lLoc));
}
