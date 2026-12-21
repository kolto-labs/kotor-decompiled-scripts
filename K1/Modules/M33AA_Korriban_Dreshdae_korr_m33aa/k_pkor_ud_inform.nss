#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
		if (((!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01)) && (!GetIsInConversation(OBJECT_SELF)))) {
			int nRandom = d3(1);
			if ((nRandom == 1)) {
				ClearAllActions();
				ActionDoCommand(UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1));
				ActionMoveToObject(GetObjectByTag("WP_kor33_informwlk_01", 0), 0, 1.0);
				object oNearestKor33a_term1 = GetNearestObjectByTag("kor33a_term1", OBJECT_SELF, 1);
				vector vPosition = GetPosition(oNearestKor33a_term1);
				ActionDoCommand(SetFacingPoint(vPosition));
				ActionPlayAnimation(11, 1.0, 6.0);
				ActionDoCommand(UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 0));
			}
			else {
				if ((nRandom == 2)) {
					ClearAllActions();
					ActionDoCommand(UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1));
					ActionMoveToObject(GetObjectByTag("WP_kor33_informwlk_03", 0), 0, 1.0);
					object oNearestKor33a_term2 = GetNearestObjectByTag("kor33a_term2", OBJECT_SELF, 1);
					vector struct4 = GetPosition(oNearestKor33a_term2);
					ActionDoCommand(SetFacingPoint(struct4));
					ActionPlayAnimation(15, 1.0, 6.0);
					ActionDoCommand(UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 0));
				}
				else {
					if ((nRandom == 3)) {
						ClearAllActions();
						ActionDoCommand(UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1));
						ActionMoveToObject(GetObjectByTag("WP_kor33_informwlk_02", 0), 0, 1.0);
						object oNearestKor33a_term3 = GetNearestObjectByTag("kor33a_term3", OBJECT_SELF, 1);
						vector struct6 = GetPosition(oNearestKor33a_term3);
						ActionDoCommand(SetFacingPoint(struct6));
						ActionPlayAnimation(0, 1.0, 6.0);
						ActionDoCommand(UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 0));
					}
				}
			}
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
