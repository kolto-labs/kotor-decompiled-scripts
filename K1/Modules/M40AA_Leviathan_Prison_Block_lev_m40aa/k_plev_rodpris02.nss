#include "k_inc_utility"
#include "k_inc_debug"
#include "k_inc_lev"

void main() {
	object oNearestLev40_guard1 = GetNearestObjectByTag("lev40_guard1", OBJECT_SELF, 1);
	if (GetIsObjectValid(oNearestLev40_guard1)) {
		Db_PostString("ATTACKING", 5, 5, 5.0);
		ChangeToStandardFaction(OBJECT_SELF, 2);
		UT_PlotMoveObject(oNearestLev40_guard1, 1);
	}
	else {
		Db_PostString("LEAVING", 5, 5, 5.0);
		LEV_LeaveArea(OBJECT_SELF, 1);
		DelayCommand(6.0, DestroyObject(OBJECT_SELF, 0.0, 0, 0.0));
	}
}
