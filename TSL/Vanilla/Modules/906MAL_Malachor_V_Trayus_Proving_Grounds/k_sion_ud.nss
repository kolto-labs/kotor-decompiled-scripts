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
								if ((GetLocalNumber(OBJECT_SELF, 13) != 4)) {
									GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 1);
									SetCommandable(1, OBJECT_SELF);
									ClearAllEffects();
									ClearAllActions();
									ActionWait(1.0);
									DelayCommand(2.5, ApplyEffectToObject(0, EffectHeal(nMaxHP), OBJECT_SELF, 0.0));
									ActionPlayAnimation(41, 1.0, 1.5);
									ActionWait(2.0);
									DelayCommand(3.0, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 0));
									AssignCommand(GetFirstPC(), ClearAllActions());
									AssignCommand(GetFirstPC(), ActionWait(3.0));
									if ((!GetLocalBoolean(OBJECT_SELF, 50))) {
										SetLocalBoolean(OBJECT_SELF, 50, 1);
										DelayCommand(3.0, ClearAllActions());
										DelayCommand(3.0, ChangeToStandardFaction(OBJECT_SELF, 5));
										DelayCommand(3.0, ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
										DelayCommand(3.0, SetLocalBoolean(OBJECT_SELF, 50, 0));
									}
								}
								else {
									GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 1);
									SetCommandable(1, OBJECT_SELF);
									ClearAllEffects();
									ClearAllActions();
									ActionWait(1.0);
									DelayCommand(1.0, ClearAllActions());
									DelayCommand(1.0, ChangeToStandardFaction(OBJECT_SELF, 5));
									DelayCommand(1.0, ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
									DelayCommand(1.0, SetLocalBoolean(OBJECT_SELF, 50, 0));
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
