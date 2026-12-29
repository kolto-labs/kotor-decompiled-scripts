void main() {
	object oFROM_102PER = GetObjectByTag("FROM_102PER", 0);
	object oWP_PC_ENTER2 = GetObjectByTag("WP_PC_ENTER2", 0);
	location lLoc = GetLocation(oWP_PC_ENTER2);
	location lLoc2 = GetLocation(oFROM_102PER);
	DelayCommand(0.1, AssignCommand(GetFirstPC(), ActionJumpToLocation(lLoc)));
}
