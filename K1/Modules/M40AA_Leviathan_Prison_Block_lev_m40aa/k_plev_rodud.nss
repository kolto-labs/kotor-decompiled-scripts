#include "k_inc_utility"
#include "k_inc_debug"
#include "k_inc_lev"

void main() {
	object oLevRodian = GetObjectByTag("LevRodian", 0);
	int int1 = GetUserDefinedEventNumber();
	if (int1 == 1001) {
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
											if (int1 == HOSTILE_RETREAT) {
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
