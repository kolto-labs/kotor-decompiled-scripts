#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	object oAreaObject = GetFirstObjectInArea(OBJECT_SELF, 1);
	Db_PostString("START CLEANUP...", 5, 7, 5.0);
	while (GetIsObjectValid(oAreaObject)) {
		Db_PostString("FOUND OBJ", 5, 6, 5.0);
		if (UT_GetPlotBooleanFlag(oAreaObject, SW_PLOT_BOOLEAN_10)) {
			Db_PostString("CLEANING UP OBJECT", 5, 5, 5.0);
			DestroyObject(oAreaObject, 0.0, 0, 0.0);
		}
		oAreaObject = GetNextObjectInArea(OBJECT_SELF, 1);
	}
}
