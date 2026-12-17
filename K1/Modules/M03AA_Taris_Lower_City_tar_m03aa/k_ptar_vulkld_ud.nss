#include "k_inc_generic"
#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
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
											if ((nUser == 2000)) {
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
}
