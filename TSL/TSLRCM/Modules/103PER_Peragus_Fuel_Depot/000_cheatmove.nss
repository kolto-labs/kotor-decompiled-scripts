void main() {
	object oT3M4 = GetObjectByTag("T3M4", 0);
	object oWP_T3_DEAD = GetObjectByTag("WP_T3_DEAD", 0);
	object oWP_T3_SMOKE = GetObjectByTag("WP_T3_SMOKE", 0);
	location lLoc = GetLocation(oWP_T3_DEAD);
	location lLoc2 = GetLocation(oWP_T3_SMOKE);
	DelayCommand(0.1, AssignCommand(oT3M4, ActionJumpToLocation(lLoc)));
	CreateObject(64, "stmventi001", lLoc2, 0);
	DelayCommand(0.2, ApplyEffectToObject(0, EffectDeath(0, 1, 0), GetObjectByTag("T3M4", 0), 0.0));
}
