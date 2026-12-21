#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	int nUser = GetUserDefinedEventNumber();
	switch (nUser) {
		case 2000:
			if ((!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01))) {
				Db_PostString("RUN AWAY!", 5, 5, 5.0);
				UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
				ActionMoveToObject(GetObjectByTag("tar10_wpwaitflee", 0), 1, 1.0);
			}
			break;
	}
}
