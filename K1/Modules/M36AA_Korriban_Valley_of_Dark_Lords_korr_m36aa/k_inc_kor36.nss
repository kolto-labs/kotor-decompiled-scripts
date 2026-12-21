// Reconstructed utility and scene helpers for the Valley of the Dark Lords.
#include "k_inc_utility"

int GetTestState() {
	return GetGlobalNumber("KOR_SITHTEST");
}

int GetYuthuraState1() {
	return GetGlobalNumber("KOR_YUTHURA1");
}

int GetJoinSith() {
	return GetGlobalNumber("KOR_SITHJOIN");
}

void SetKnowsDFCellGlobal(int bValue) {
	SetGlobalBoolean("KOR_KNDFCELL", bValue);
}

int GetDakLeaveGlobal() {
	return GetGlobalBoolean("KOR_DAK_LEAVE");
}

void SetDakLeaveGlobal(int bValue) {
	SetGlobalBoolean("KOR_DAK_LEAVE", bValue);
}

void LeaveForSithAcademy() {
	object oWaypoint1 = GetObjectByTag("k36_way_leave1", 0);
	object oWaypoint2 = GetObjectByTag("k36_way_leave2", 0);
	object oWaypoint3 = GetObjectByTag("k36_way_leave3", 0);
	object oWaypoint4 = GetObjectByTag("k36_way_leave4", 0);
	object oWaypoint5 = GetObjectByTag("k36_way_leave5", 0);
	object oAcademyExit = GetObjectByTag("K36_WAY_K35", 0);
	ActionMoveToObject(oWaypoint1, 1, 1.0);
	ActionMoveToObject(oWaypoint2, 1, 1.0);
	ActionMoveToObject(oWaypoint3, 1, 1.0);
	ActionMoveToObject(oWaypoint4, 1, 1.0);
	ActionMoveToObject(oWaypoint5, 1, 1.0);
	ActionMoveToObject(oAcademyExit, 1, 1.0);
	ActionDoCommand(DestroyObject(OBJECT_SELF, 0.0, 1, 0.0));
	SetCommandable(0, OBJECT_SELF);
}

int GetAcademyTriggerFiredLocal() {
	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01);
}

void SetAcademyTriggerFiredLocal(int bValue) {
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, bValue);
}

void SpawnValleyCreature(int nObjectType, string sResRef, location lSpawn) {
	object oCreature = CreateObject(nObjectType, sResRef, lSpawn, 0);
}
