#include "k_inc_generic"
#include "k_inc_utility"
#include "k_inc_debug"

void sub3(object objectParam1);

void sub3(object objectParam1) {
	UT_SetPlotBooleanFlag(objectParam1, SW_PLOT_BOOLEAN_10, 1);
}

void main() {
	int int1 = GetUserDefinedEventNumber();
	switch (int1) {
		case 1001:
			if (GetIsConversationActive()) {
				return;
			}
			if (Random(2) == 0) {
				ActionPlayAnimation(6, 1.0, 3.0);
			}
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
			if (!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01)) {
				UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
			}
			else {
				if (GetDistanceBetween(OBJECT_SELF, GetFirstPC()) < 20.0) {
					object oNPC;
					int int6 = 0;
					while (int6 < GetPartyMemberCount()) {
						oNPC = GetPartyMemberByIndex(int6);
						AssignCommand(oNPC, ClearAllActions());
						CancelCombat(oNPC);
						(int6++);
					}
					sub3(OBJECT_SELF);
					SetPartyLeader((-1));
					SetGlobalNumber("Tar_BullMerc", 2);
					Db_PostString("WAITING", 5, 5, 2.0);
					ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "");
				}
				else {
					sub3(OBJECT_SELF);
					SetGlobalNumber("Tar_BullMerc", 2);
					UT_PlotMoveObject(GetObjectByTag("tar02_wpnpcext", 0), 1);
				}
			}
			break;
		case 2001:
			Db_PostString("TALKING", 5, 5, 5.0);
			ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "");
			break;
	}
}
