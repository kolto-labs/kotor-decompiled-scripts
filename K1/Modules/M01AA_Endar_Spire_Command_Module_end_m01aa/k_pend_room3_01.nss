#include "k_inc_end"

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
								int nGlobal = GetGlobalNumber("END_ROOM3_DEAD");
								object oTrask = GetTrask();
								object oPC = GetFirstPC();
								int nCurHP = GetCurrentHitPoints(oPC);
								int nMaxHP = GetMaxHitPoints(oPC);
								int nCurrentHP = GetCurrentHitPoints(oTrask);
								int nTraskMaxHP = GetMaxHitPoints(oTrask);
								if ((nGlobal >= 1)) {
									SetTraskState(TRASK_ROOM3_DONE);
									SetLocked(GetObjectByTag("end_door05", 0), 0);
									if (((nCurrentHP < nTraskMaxHP) || (nCurHP < nMaxHP))) {
										CancelCombat(GetTrask());
										CancelCombat(GetFirstPC());
										DelayCommand(1.0, TalkTrask());
									}
								}
								SetGlobalNumber("END_ROOM3_DEAD", (nGlobal + 1));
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
