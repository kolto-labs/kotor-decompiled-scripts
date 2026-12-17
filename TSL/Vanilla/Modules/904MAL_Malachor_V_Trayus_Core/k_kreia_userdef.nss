#include "k_inc_generic"
#include "k_inc_utility"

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
							int nCurHP = GetCurrentHitPoints(OBJECT_SELF);
							int nMaxHP = GetMaxHitPoints(OBJECT_SELF);
							int int7 = (nCurHP / nMaxHP);
							if ((nCurHP < 10)) {
								GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 1);
								SetCommandable(1, OBJECT_SELF);
								ClearAllEffects();
								ClearAllActions();
								SurrenderToEnemies();
								CancelCombat(OBJECT_SELF);
								AssignCommand(GetFirstPC(), ClearAllActions());
								if ((!GetLocalBoolean(OBJECT_SELF, 50))) {
									SetLocalBoolean(OBJECT_SELF, 50, 1);
									DelayCommand(0.1, ClearAllActions());
									AssignCommand(GetFirstPC(), ActionJumpToObject(GetObjectByTag("wp_kreia_player", 0), 1));
									DelayCommand(0.1, ActionJumpToObject(GetObjectByTag("sp_kreia", 0), 1));
									DelayCommand(0.1, ChangeToStandardFaction(OBJECT_SELF, 5));
									DelayCommand(0.2, ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
									DelayCommand(0.2, SetLocalBoolean(OBJECT_SELF, 50, 0));
									SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
									DelayCommand(0.8, SetGlobalFadeIn(0.1, 2.0, 0.0, 0.0, 0.0));
								}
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
