#include "k_inc_generic"
#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	int int1 = GetUserDefinedEventNumber();
	if ((int1 == 1001)) {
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
											if ((int1 == 2000)) {
												if ((!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01))) {
													UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
												}
												else {
													if ((!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02))) {
														UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02, 1);
													}
													else {
														Db_PostString("BEK DIED", 5, 5, 5.0);
														SetPlotFlag(OBJECT_SELF, 0);
														ClearAllEffects();
														int int5;
														object object1;
														int5 = 0;
														while ((int5 < 5)) {
															object1 = GetObjectByTag(("tar03_vulkcut" + IntToString(int5)), 0);
															AssignCommand(object1, ClearAllActions());
															AssignCommand(object1, SurrenderToEnemies());
															(int5++);
														}
														DelayCommand(1.0, ActionResumeConversation());
													}
												}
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
}
