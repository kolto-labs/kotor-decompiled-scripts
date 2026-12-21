#include "k_inc_generic"
#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	int nUser = GetUserDefinedEventNumber();
	switch (nUser) {
		case 1001:
			break;
		case 1002:
			break;
		case 1003:
			break;
		case 1004:
			break;
		case 1005:
			break;
		case 1006:
			break;
		case 1007:
			break;
		case 1008:
			break;
		case 1009:
			break;
		case 1010:
			break;
		case 2000:
			if ((!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01))) {
				UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
			}
			else {
				SetGlobalNumber("Tar_BullMerc", 2);
				Db_PostString("WAITING", 5, 5, 2.0);
				ActionWait(12.0);
				ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "");
			}
			break;
		case 2001:
			Db_PostString("TALKING", 5, 5, 5.0);
			ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "");
			break;
	}
}
