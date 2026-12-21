#include "k_inc_generic"
#include "k_inc_utility"
#include "k_inc_kor_quest"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
	}
	else {
		if ((nUser == 1002)) {
		}
		else {
			if ((nUser == 1003)) {
				int nCurHP = GetCurrentHitPoints(GetFirstPC());
				AurPostString(("Revan says, 'Your HP = " + IntToString(nCurHP)), 5, 6, 1.0);
				if (((nCurHP < 5) && (!GetLocalBoolean(OBJECT_SELF, 42)))) {
					SetLocalBoolean(OBJECT_SELF, 42, 1);
					QuestFail();
					SurrenderToEnemies();
					CancelCombat(GetFirstPC());
					ChangeToStandardFaction(OBJECT_SELF, 5);
					NoClicksFor(1.2);
					DelayCommand(0.5, DestroyObject(OBJECT_SELF, 0.0, 0, 0.0, 0));
				}
			}
			else {
				if ((nUser == 1004)) {
				}
				else {
					if ((nUser == 1005)) {
					}
					else {
						if ((nUser == 1006)) {
							AurPostString("Revan says, 'Be gentle!'", 5, 5, 1.0);
							if (((GetCurrentHitPoints(OBJECT_SELF) < 30) && (!GetLocalBoolean(OBJECT_SELF, 40)))) {
								SetLocalBoolean(OBJECT_SELF, 40, 1);
								QuestSuccess();
								GiveXPToCreature(GetFirstPC(), 1000);
								SurrenderToEnemies();
								CancelCombat(GetFirstPC());
								ChangeToStandardFaction(OBJECT_SELF, 5);
								NoClicksFor(1.2);
								DelayCommand(0.5, DestroyObject(OBJECT_SELF, 0.0, 0, 0.0, 0));
							}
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
											if ((nUser == 1011)) {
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
}
