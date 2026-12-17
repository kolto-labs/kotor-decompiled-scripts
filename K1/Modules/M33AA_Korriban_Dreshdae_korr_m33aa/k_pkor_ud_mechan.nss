#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
		if ((!GetIsInConversation(OBJECT_SELF))) {
			if ((!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01))) {
				int nRandom = d4(1);
				if ((nRandom == 1)) {
					ClearAllActions();
					ActionDoCommand(UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1));
					ActionMoveToObject(GetObjectByTag("WP_kor33_mechanic_01", 0), 0, 1.0);
					object oNearestKor33a_ship1 = GetNearestObjectByTag("kor33a_ship1", OBJECT_SELF, 1);
					vector vPosition = GetPosition(oNearestKor33a_ship1);
					ActionDoCommand(SetFacingPoint(vPosition));
					ActionPlayAnimation(20, 1.0, 2.0);
					ActionPlayAnimation(15, 1.0, 2.0);
					ActionPlayAnimation(10, 1.0, 2.0);
					ActionPlayAnimation(11, 1.0, 2.0);
					ActionDoCommand(UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 0));
				}
				else {
					if ((nRandom == 2)) {
						ClearAllActions();
						ActionDoCommand(UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1));
						ActionMoveToObject(GetObjectByTag("WP_kor33_mechanic_04", 0), 0, 1.0);
						object oNearestKor33a_ship2 = GetNearestObjectByTag("kor33a_ship2", OBJECT_SELF, 1);
						vector struct4 = GetPosition(oNearestKor33a_ship2);
						ActionDoCommand(SetFacingPoint(struct4));
						ActionPlayAnimation(11, 1.0, 2.0);
						ActionPlayAnimation(20, 1.0, 2.0);
						ActionPlayAnimation(15, 1.0, 2.0);
						ActionPlayAnimation(10, 1.0, 2.0);
						ActionDoCommand(UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 0));
					}
					else {
						if ((nRandom == 3)) {
							ClearAllActions();
							ActionDoCommand(UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1));
							ActionMoveToObject(GetObjectByTag("WP_kor33_mechanic_06", 0), 0, 1.0);
							object oKor33a_ship4 = GetObjectByTag("kor33a_ship4", 0);
							vector struct6 = GetPosition(oKor33a_ship4);
							ActionDoCommand(SetFacingPoint(struct6));
							ActionPlayAnimation(10, 1.0, 2.0);
							ActionPlayAnimation(11, 1.0, 2.0);
							ActionPlayAnimation(20, 1.0, 2.0);
							ActionPlayAnimation(15, 1.0, 2.0);
							ActionDoCommand(UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 0));
						}
						else {
							if ((nRandom == 4)) {
								ClearAllActions();
								ActionDoCommand(UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1));
								ActionMoveToObject(GetObjectByTag("WP_kor33_mechanic_08", 0), 0, 1.0);
								object oNearestKor33a_ship3 = GetNearestObjectByTag("kor33a_ship3", OBJECT_SELF, 1);
								vector struct8 = GetPosition(oNearestKor33a_ship3);
								ActionDoCommand(SetFacingPoint(struct8));
								ActionPlayAnimation(15, 1.0, 2.0);
								ActionPlayAnimation(10, 1.0, 2.0);
								ActionPlayAnimation(11, 1.0, 2.0);
								ActionPlayAnimation(20, 1.0, 2.0);
								ActionDoCommand(UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 0));
							}
						}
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
