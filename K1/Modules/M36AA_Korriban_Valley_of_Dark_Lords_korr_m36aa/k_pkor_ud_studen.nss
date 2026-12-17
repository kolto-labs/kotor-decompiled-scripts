#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
		if (GetGlobalBoolean("KOR_END_HOSTILE")) {
			DestroyObject(OBJECT_SELF, 0.0, 1, 0.0);
		}
		else {
			if (((!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01)) && (!GetIsInConversation(OBJECT_SELF)))) {
				int nRandom = d4(1);
				if ((nRandom == 1)) {
					ClearAllActions();
					ActionDoCommand(UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1));
					ActionMoveToObject(GetObjectByTag("WP_kor36_sithstudf_01", 0), 0, 1.0);
					object oNearestKor36_archsite1 = GetNearestObjectByTag("kor36_archsite1", OBJECT_SELF, 1);
					vector vPosition = GetPosition(oNearestKor36_archsite1);
					ActionDoCommand(SetFacingPoint(vPosition));
					ActionPlayAnimation(29, 1.0, 15.0);
					ActionDoCommand(UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 0));
				}
				else {
					if ((nRandom == 2)) {
						ClearAllActions();
						ActionDoCommand(UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1));
						ActionMoveToObject(GetObjectByTag("WP_kor36_sithstudf_02", 0), 0, 1.0);
						object object5 = GetNearestObjectByTag("kor36_archsite1", OBJECT_SELF, 1);
						vector struct4 = GetPosition(object5);
						ActionDoCommand(SetFacingPoint(struct4));
						ActionPlayAnimation(29, 1.0, 15.0);
						ActionDoCommand(UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 0));
					}
					else {
						if ((nRandom == 3)) {
							ClearAllActions();
							ActionDoCommand(UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1));
							ActionMoveToObject(GetObjectByTag("WP_kor36_sithstudf_03", 0), 0, 1.0);
							object oNearestKor36_archsite2 = GetNearestObjectByTag("kor36_archsite2", OBJECT_SELF, 1);
							vector struct6 = GetPosition(oNearestKor36_archsite2);
							ActionDoCommand(SetFacingPoint(struct6));
							ActionPlayAnimation(29, 1.0, 15.0);
							ActionDoCommand(UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 0));
						}
						else {
							if ((nRandom == 4)) {
								ClearAllActions();
								ActionDoCommand(UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1));
								ActionMoveToObject(GetObjectByTag("WP_kor36_sithstudf_04", 0), 0, 1.0);
								object object11 = GetNearestObjectByTag("kor36_archsite2", OBJECT_SELF, 1);
								vector struct8 = GetPosition(object11);
								ActionDoCommand(SetFacingPoint(struct8));
								ActionPlayAnimation(29, 1.0, 15.0);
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
