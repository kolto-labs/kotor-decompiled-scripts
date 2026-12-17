#include "k_inc_debug"
#include "k_inc_lev"

void main() {
	object oLevRodian = GetObjectByTag("LevRodian", 0);
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
		if (UT_GetTalkedToBooleanFlag(GetNearestObjectByTag("lev40_cell08", OBJECT_SELF, 1))) {
			if (GetIsObjectValid(GetObjectByTag("lev40_guard1", 0))) {
				AssignCommand(oLevRodian, ActionAttack(GetObjectByTag("lev40_guard1", 0), 0));
			}
			else {
				Db_PostString("LEAVING", 5, 5, 5.0);
				LEV_LeaveArea(oLevRodian, 1);
				DelayCommand(18.0, DestroyObject(oLevRodian, 0.0, 0, 0.0));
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
