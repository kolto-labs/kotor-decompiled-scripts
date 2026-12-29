#include "k_inc_utility"
#include "k_inc_debug"

void sub3(object objectParam1);
void sub2(object objectParam1);

void sub3(object objectParam1) {
	UT_SetPlotBooleanFlag(objectParam1, SW_PLOT_BOOLEAN_10, 1);
}

void sub2(object objectParam1) {
	AssignCommand(objectParam1, ClearAllActions());
	AssignCommand(objectParam1, ActionMoveToObject(GetObjectByTag("tar09_wpalarm", 0), 1, 1.0));
}

void main() {
	object oNearestSithPatrol091;
	int int1 = 1;
	while ((int1 < 4) && GetIsObjectValid(oNearestSithPatrol091 = GetNearestObjectByTag("SithPatrol091", OBJECT_SELF, int1))) {
		Db_PostString("GUARD COMING", 5, (5 + int1), 5.0);
		DelayCommand((1.0 * (int1 - 1)), sub2(oNearestSithPatrol091));
		(int1++);
	}
	sub3(OBJECT_SELF);
	ChangeToStandardFaction(OBJECT_SELF, 1);
	UT_PlotMoveObject(GetObjectByTag("sw_exit", 0), 1);
}
