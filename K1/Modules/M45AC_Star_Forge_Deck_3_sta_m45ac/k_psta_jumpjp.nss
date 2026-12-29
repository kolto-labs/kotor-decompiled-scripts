void main() {
	location lLoc = GetLocation(GetObjectByTag("sta_bast_pc_move0", 0));
	AssignCommand(GetFirstPC(), JumpToLocation(lLoc));
}
