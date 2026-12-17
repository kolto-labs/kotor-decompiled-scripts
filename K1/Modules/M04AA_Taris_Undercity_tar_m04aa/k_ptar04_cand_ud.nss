#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	int nUser = GetUserDefinedEventNumber();
	switch (nUser) {
		case 100:
			if ((!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01))) {
				UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
				Db_PostString("GHOUL DIED1", 5, 5, 1.0);
			}
			else {
				if ((!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02))) {
					UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02, 1);
					Db_PostString("GHOUL DIED2", 5, 5, 1.0);
				}
				else {
					Db_PostString("GHOUL DIED3", 5, 5, 1.0);
					ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "");
				}
			}
			break;
	}
}
