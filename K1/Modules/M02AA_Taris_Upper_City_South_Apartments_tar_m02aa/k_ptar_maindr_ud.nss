#include "k_inc_generic"
#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	int int1 = GetUserDefinedEventNumber();
	if ((int1 == 1001)) {
		object oNearestTar02_wpsweep = GetNearestObjectByTag("tar02_wpsweep", OBJECT_SELF, 1);
		if (UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02)) {
			UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02, 0);
			UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
			GN_WalkWayPoints();
		}
		else {
			if (UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01)) {
				UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 0);
			}
			else {
				if ((GetDistanceBetween(OBJECT_SELF, oNearestTar02_wpsweep) < 4.0)) {
					Db_PostString("SWEEPING", 5, 5, 5.0);
					ClearAllActions();
					ActionMoveToObject(oNearestTar02_wpsweep, 0, 1.0);
					ActionPlayAnimation(118, 1.0, 0.0);
					ActionPlayAnimation(118, 1.0, 0.0);
					ActionPlayAnimation(118, 1.0, 0.0);
					ActionDoCommand(UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02, 1));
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
