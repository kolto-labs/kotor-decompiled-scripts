#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int int1 = GetUserDefinedEventNumber();
	if ((int1 == 1001)) {
		if (((!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01)) && (!GetIsInConversation(OBJECT_SELF)))) {
			int int5 = d2(1);
			if ((int5 == 1)) {
				ClearAllActions();
				ActionDoCommand(UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1));
				object oNearestKor33a_computer1 = GetNearestObjectByTag("kor33a_computer1", OBJECT_SELF, 1);
				vector vPosition = GetPosition(oNearestKor33a_computer1);
				ActionDoCommand(SetFacingPoint(vPosition));
				ActionDoCommand(UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 0));
			}
			else {
				if ((int5 == 2)) {
					ClearAllActions();
					ActionDoCommand(UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1));
					object oNearestKor33a_computer2 = GetNearestObjectByTag("kor33a_computer2", OBJECT_SELF, 1);
					vector struct4 = GetPosition(oNearestKor33a_computer2);
					ActionDoCommand(SetFacingPoint(struct4));
					ActionDoCommand(UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 0));
				}
			}
		}
	}
	else {
		if ((int1 == 1002)) {
		}
		else {
			if ((int1 == 1003)) {
			}
			else {
				if ((int1 == 1004)) {
				}
				else {
					if ((int1 == 1005)) {
					}
					else {
						if ((int1 == 1006)) {
						}
						else {
							if ((int1 == 1007)) {
							}
							else {
								if ((int1 == 1008)) {
								}
								else {
									if ((int1 == 1009)) {
									}
									else {
										if ((int1 == 1010)) {
										}
										else {
											if ((int1 == HOSTILE_RETREAT)) {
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
