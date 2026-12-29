#include "k_inc_utility"
#include "k_inc_debug"

void sub3(object objectParam1);

void sub3(object objectParam1) {
	Db_PostString(("MOVING OUT - " + GetTag(objectParam1)), 5, 5, 5.0);
	ClearAllActions();
	ActionMoveToLocation(GetLocation(objectParam1), 1);
}

void main() {
	object oNearestLev40_wpsithspawnb = GetNearestObjectByTag("lev40_wpsithspawnb", OBJECT_SELF, 1);
	object oG_sithtroop06;
	object oEntering = GetEnteringObject();
	object object6 = OBJECT_SELF;
	if (((!UT_GetTalkedToBooleanFlag(OBJECT_SELF)) && GetGlobalBoolean("LEV_SAULDEAD")) && GetIsPC(oEntering)) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		oG_sithtroop06 = CreateObject(1, "g_sithtroop06", GetLocation(oNearestLev40_wpsithspawnb), 0);
		AssignCommand(oG_sithtroop06, sub3(oEntering));
	}
}
