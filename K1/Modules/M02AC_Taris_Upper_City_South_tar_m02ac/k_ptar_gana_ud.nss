#include "k_inc_utility"
#include "k_inc_debug"

void sub2(object objectParam1);

void sub2(object objectParam1) {
	UT_SetPlotBooleanFlag(objectParam1, SW_PLOT_BOOLEAN_10, 1);
}

void main() {
	int int1 = GetUserDefinedEventNumber();
	switch (int1) {
		case 2000:
			if (GetGlobalNumber("tar_gana") == 30) {
				object object1 = OBJECT_SELF;
				Db_PostString("GANA FLEEING", 5, 5, 5.0);
				sub2(OBJECT_SELF);
				BarkString(OBJECT_SELF, 22213);
				UT_PlotMoveObject(GetObjectByTag("tar02_ganaext", 0), 1);
			}
			break;
	}
}
