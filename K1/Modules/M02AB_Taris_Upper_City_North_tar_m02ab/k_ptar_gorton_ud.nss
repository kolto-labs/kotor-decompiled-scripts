#include "k_inc_generic"
#include "k_inc_utility"
#include "k_inc_debug"

void sub4();

void sub4() {
	if (!GetIsConversationActive()) {
		ActionPlayAnimation(7, 1.0, 3.0);
	}
	else {
		ActionWait(3.0);
	}
	ActionDoCommand(sub4());
}

void main() {
	int int1 = GetUserDefinedEventNumber();
	if (int1 == 1001) {
		if (!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01)) {
			UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
		}
		else {
			if (!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02)) {
				UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02, 1);
			}
			else {
				UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 0);
				UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02, 0);
				if ((!GetIsConversationActive()) && (GetDistanceBetween(OBJECT_SELF, GetPartyMemberByIndex(0)) < 15.0)) {
					Db_PostString("ONE LINER", 5, 5, 5.0);
					SetGlobalBoolean("TAR_GORTONONELINER", 1);
					ClearAllActions();
					ActionStartConversation(OBJECT_SELF, "", 0, 0, 1, "", "", "", "", "", "");
					sub4();
				}
			}
		}
		if (!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_03)) {
			UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_03, 1);
			sub4();
		}
	}
	else {
		if (int1 == 1002) {
		}
		else {
			if (int1 == 1003) {
			}
			else {
				if (int1 == 1004) {
				}
				else {
					if (int1 == 1005) {
					}
					else {
						if (int1 == 1006) {
						}
						else {
							if (int1 == 1007) {
							}
							else {
								if (int1 == 1008) {
								}
								else {
									if (int1 == 1009) {
									}
									else {
										if (int1 == 1010) {
										}
										else {
											if (int1 == 2000) {
												ClearAllActions();
												UT_NPC_InitConversation(GetTag(OBJECT_SELF), "", OBJECT_INVALID);
											}
										}
									}
								}
							}
						}
					}
				}
			}
		}
	}
}
