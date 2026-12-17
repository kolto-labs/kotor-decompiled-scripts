#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
		if (GetGlobalBoolean("KOR_END_HOSTILE")) {
			DestroyObject(OBJECT_SELF, 0.0, 1, 0.0);
		}
		if (((!GetIsInConversation(OBJECT_SELF)) && (!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01)))) {
			ClearAllActions();
			UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
			object oNearestKor35_sithteach3 = GetNearestObjectByTag("kor35_sithteach3", OBJECT_SELF, 1);
			vector vPosition = GetPosition(oNearestKor35_sithteach3);
			ActionDoCommand(SetFacingPoint(vPosition));
			ActionPlayAnimation(3, 1.0, 1000.0);
			ActionDoCommand(UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 0));
		}
	}
	else {
		if ((nUser == 1002)) {
		}
		else {
			if ((nUser == 1003)) {
			}
			else {
				if ((nUser == 1004)) {
				}
				else {
					if ((nUser == 1005)) {
					}
					else {
						if ((nUser == 1006)) {
						}
						else {
							if ((nUser == 1007)) {
							}
							else {
								if ((nUser == 1008)) {
								}
								else {
									if ((nUser == 1009)) {
									}
									else {
										if ((nUser == 1010)) {
										}
										else {
											if ((nUser == HOSTILE_RETREAT)) {
												UT_ReturnToBase("wp_homebase");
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
