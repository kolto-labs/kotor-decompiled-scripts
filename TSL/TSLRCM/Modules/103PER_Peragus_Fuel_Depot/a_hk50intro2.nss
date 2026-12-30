void main() {
	object oWP_HK50_INTRO_PC2 = GetObjectByTag("WP_HK50_INTRO_PC1", 0);
	location lLoc = GetLocation(oWP_HK50_INTRO_PC2);
	AssignCommand(GetFirstPC(), ActionJumpToLocation(lLoc));
	oWP_HK50_INTRO_PC2 = GetObjectByTag("WP_HK50_INTRO_PC2", 0);
	lLoc = GetLocation(oWP_HK50_INTRO_PC2);
	DelayCommand(0.5, AssignCommand(GetFirstPC(), ActionMoveToLocation(lLoc, 0)));
	vector struct2 = GetPositionFromLocation(lLoc);
	DelayCommand(2.0, AssignCommand(OBJECT_SELF, SetFacingPoint(struct2)));
}
