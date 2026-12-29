#include "k_inc_utility"
#include "k_inc_generic"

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
								SetGlobalNumber("KOR_MEKEL_KILLED", 1);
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
											if (int1 == 100) {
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
