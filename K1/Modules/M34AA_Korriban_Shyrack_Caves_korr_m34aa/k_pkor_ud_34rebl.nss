#include "k_inc_generic_v1"
#include "k_inc_debug"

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
								int int3 = (GetGlobalNumber("KOR_RENSITH_DEAD") + 1);
								SetGlobalNumber("KOR_RENSITH_DEAD", int3);
								if (int3 >= 3) {
									SetGlobalNumber("KOR_RENEGADE_DEAL", 2);
									AddJournalQuestEntry("kor35_renegadesith", 30, 0);
									GivePlotXP("kor35_renegadesith", 75);
								}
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
											if (int1 == 34) {
												object oK34_WAY_K33 = GetObjectByTag("K34_WAY_K33", 0);
												ActionMoveToObject(oK34_WAY_K33, 1, 1.0);
												ActionDoCommand(DestroyObject(OBJECT_SELF, 0.0, 0, 0.0));
												SetCommandable(0, OBJECT_SELF);
											}
											else {
												if (int1 == 134) {
													object object3 = GetItemPossessedBy(OBJECT_SELF, "G_W_BLSTRPSTL001");
													if (GetIsObjectValid(object3)) {
														ClearAllActions();
														ActionEquipItem(object3, 4, 0);
														Db_PostString("Sword valid", 10, 10, 4.0);
													}
													else {
														Db_PostString("Sword not valid", 10, 10, 4.0);
													}
													object oNPC = GetPartyMemberByIndex(0);
													object object7 = GetPartyMemberByIndex(1);
													if (GetIsObjectValid(object7)) {
														DelayCommand(0.5, GN_DetermineCombatRound(object7));
													}
													else {
														DelayCommand(0.5, GN_DetermineCombatRound(oNPC));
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
}
