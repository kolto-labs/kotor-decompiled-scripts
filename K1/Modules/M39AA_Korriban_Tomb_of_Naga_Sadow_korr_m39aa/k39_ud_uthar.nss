#include "k_inc_generic"
#include "k_inc_kor39"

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
								object oPC = GetFirstPC();
								SetGlobalNumber("KOR_START_FINAL", 3);
								object oYuthura = GetObjectByTag("kor39_yuthura", 0);
								if ((GetSithHostile() == 2)) {
									CancelCombat(oYuthura);
									UT_NPC_InitConversation("kor39_yuthura", "", OBJECT_INVALID);
								}
								else {
									if (((GetSithHostile() == 3) && GetIsDead(oYuthura))) {
										object oDoorExit = GetObjectByTag("kor39_kor36", 0);
										SetLocked(oDoorExit, FALSE);
										object oDoorAcid = GetObjectByTag("kor39_dooracid", 0);
										SetLocked(oDoorAcid, FALSE);
										object oDoorStarMap = GetObjectByTag("k39_door_starmap", 0);
										SetLocked(oDoorStarMap, FALSE);
										SetSithHostile(6);
										if ((!GetGlobalBoolean("KOR_PC_SITH"))) {
										}
									}
									else {
										if ((GetSithHostile() == 4)) {
											object oDoorExit = GetObjectByTag("kor39_kor36", 0);
											SetLocked(oDoorExit, FALSE);
											object oDoorAcid = GetObjectByTag("kor39_dooracid", 0);
											SetLocked(oDoorAcid, FALSE);
											object oDoorStarMap = GetObjectByTag("k39_door_starmap", 0);
											SetLocked(oDoorStarMap, FALSE);
											SetSithHostile(6);
										}
									}
								}
								if (((GetGlobalNumber("KOR_FINAL_TEST") == 4) && GetIsDead(oYuthura))) {
									object oDoorExit = GetObjectByTag("kor39_kor36", 0);
									SetLocked(oDoorExit, FALSE);
									object oDoorAcid = GetObjectByTag("kor39_dooracid", 0);
									SetLocked(oDoorAcid, FALSE);
									object oDoorStarMap = GetObjectByTag("k39_door_starmap", 0);
									SetLocked(oDoorStarMap, FALSE);
								}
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
