#include "k_inc_generic"
#include "k_inc_kor39"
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
							if ((((GetMinOneHP(OBJECT_SELF) == 1) && (GetCurrentHitPoints(OBJECT_SELF) <= 10)) && (GetStandardFaction(OBJECT_SELF) == 1))) {
								Db_PostString("YUTHURA SURRENDERING", 5, 5, 4.0);
								SetGlobalBoolean("KOR_YUTH_YIELD", 1);
								SurrenderToEnemies();
								DelayCommand(0.4, SurrenderToEnemies());
								NoClicksFor(0.8);
								DelayCommand(0.6, ActionStartConversation(GetFirstPC(), "", 0, 0, 1, "", "", "", "", "", ""));
							}
						}
						else {
							if ((nUser == 1007)) {
								SetGlobalNumber("KOR_START_FINAL", 3);
								object oUthar = GetObjectByTag("kor39_utharwynn", 0);
								if ((GetSithHostile() == 1)) {
									if ((!GetIsDead(oUthar))) {
										object oPC = GetFirstPC();
										CancelCombat(oUthar);
										UT_NPC_InitConversation("kor39_utharwynn", "", OBJECT_INVALID);
									}
								}
								else {
									if (((GetSithHostile() == 3) && GetIsDead(oUthar))) {
										object oDoorExit = GetObjectByTag("kor39_kor36", 0);
										SetLocked(oDoorExit, FALSE);
										object oDoorAcid = GetObjectByTag("kor39_dooracid", 0);
										SetLocked(oDoorAcid, FALSE);
										object oDoorStarMap = GetObjectByTag("k39_door_starmap", 0);
										SetLocked(oDoorStarMap, FALSE);
										SetSithHostile(6);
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
								if (((GetGlobalNumber("KOR_FINAL_TEST") == 4) && GetIsDead(oUthar))) {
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
