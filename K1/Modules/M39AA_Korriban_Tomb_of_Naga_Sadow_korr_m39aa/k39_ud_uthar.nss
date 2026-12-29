#include "k_inc_generic"
#include "k_inc_kor39"

void sub4(int intParam1) {
	SetGlobalNumber("KOR39_SITH_HOSTILE", intParam1);
}

int sub1() {
	return GetGlobalNumber("KOR39_SITH_HOSTILE");
}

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
								object oPC = GetFirstPC();
								SetGlobalNumber("KOR_START_FINAL", 3);
								object oKor39_yuthura = GetObjectByTag("kor39_yuthura", 0);
								if ((sub1() == 2)) {
									CancelCombat(oKor39_yuthura);
									UT_NPC_InitConversation("kor39_yuthura", "", OBJECT_INVALID);
								}
								else {
									if (((sub1() == 3) && GetIsDead(oKor39_yuthura))) {
										object oKor39_kor36 = GetObjectByTag("kor39_kor36", 0);
										SetLocked(oKor39_kor36, 0);
										object oKor39_dooracid = GetObjectByTag("kor39_dooracid", 0);
										SetLocked(oKor39_dooracid, 0);
										object oK39_door_starmap = GetObjectByTag("k39_door_starmap", 0);
										SetLocked(oK39_door_starmap, 0);
										sub4(6);
										if ((!GetGlobalBoolean("KOR_PC_SITH"))) {
										}
									}
									else {
										if ((sub1() == 4)) {
											object object11 = GetObjectByTag("kor39_kor36", 0);
											SetLocked(object11, 0);
											object object13 = GetObjectByTag("kor39_dooracid", 0);
											SetLocked(object13, 0);
											object object15 = GetObjectByTag("k39_door_starmap", 0);
											SetLocked(object15, 0);
											sub4(6);
										}
									}
								}
								if (((GetGlobalNumber("KOR_FINAL_TEST") == 4) && GetIsDead(oKor39_yuthura))) {
									object object17 = GetObjectByTag("kor39_kor36", 0);
									SetLocked(object17, 0);
									object object19 = GetObjectByTag("kor39_dooracid", 0);
									SetLocked(object19, 0);
									object object21 = GetObjectByTag("k39_door_starmap", 0);
									SetLocked(object21, 0);
								}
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
