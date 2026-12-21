#include "k_inc_utility"
#include "k_inc_generic"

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
								SetGlobalNumber("KOR_MEKEL_KILLED", 1);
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
											if ((nUser == 100)) {
												object oK38b_door_jorak = GetObjectByTag("k38b_door_jorak", 0);
												object oKor38b_mekel = GetObjectByTag("kor38b_mekel", 0);
												SetLocked(oK38b_door_jorak, 0);
												if (GetIsObjectValid(oKor38b_mekel)) {
													CancelCombat(oKor38b_mekel);
													ClearAllEffects();
													ChangeToStandardFaction(oKor38b_mekel, 5);
													UT_NPC_InitConversation("kor38b_mekel", "", OBJECT_INVALID);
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
