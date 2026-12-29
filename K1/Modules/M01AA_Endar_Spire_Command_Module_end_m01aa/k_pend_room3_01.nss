#include "k_inc_end"

void main() {
	int int1 = GetUserDefinedEventNumber();
	if (int1 == 1001) {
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
								int nGlobal = GetGlobalNumber("END_ROOM3_DEAD");
								object object1 = GetTrask();
								object oPC = GetFirstPC();
								int nCurHP = GetCurrentHitPoints(oPC);
								int nMaxHP = GetMaxHitPoints(oPC);
								int int9 = GetCurrentHitPoints(object1);
								int int11 = GetMaxHitPoints(object1);
								if (nGlobal >= 1) {
									SetTraskState(TRASK_ROOM3_DONE);
									SetLocked(GetObjectByTag("end_door05", 0), 0);
									if ((int9 < int11) || (nCurHP < nMaxHP)) {
										CancelCombat(GetTrask());
										CancelCombat(GetFirstPC());
										DelayCommand(1.0, TalkTrask());
									}
								}
								SetGlobalNumber("END_ROOM3_DEAD", (nGlobal + 1));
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
