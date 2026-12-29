void main() {
	SetLockHeadFollowInDialog(GetFirstPC(), 1);
	object oHK50 = GetObjectByTag("HK50", 0);
	object oWP_HK50_INTRO_PC1 = GetObjectByTag("WP_HK50_INTRO_PC1", 0);
	location lLoc = GetLocation(oWP_HK50_INTRO_PC1);
	DelayCommand(2.5, AssignCommand(oHK50, ActionMoveToLocation(lLoc, 0)));
	object oWP_HK50_INTRO_PC2 = GetObjectByTag("WP_HK50_INTRO_PC2", 0);
	location lLoc2 = GetLocation(oWP_HK50_INTRO_PC2);
	vector struct2 = GetPositionFromLocation(lLoc2);
	DelayCommand(2.5, AssignCommand(oHK50, ActionDoCommand(SetFacingPoint(struct2))));
}
