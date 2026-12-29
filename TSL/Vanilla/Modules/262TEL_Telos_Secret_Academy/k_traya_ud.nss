#include "k_inc_hawk"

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
							int nCurHP = GetCurrentHitPoints(OBJECT_SELF);
							int nMaxHP = GetMaxHitPoints(OBJECT_SELF);
							int int7 = (nCurHP / nMaxHP);
							if (nCurHP < 10) {
								GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 1);
								SetCommandable(1, OBJECT_SELF);
								ClearAllEffects();
								ClearAllActions();
								CancelCombat(OBJECT_SELF);
								CancelCombat(GetFirstPC());
								CancelCombat(GetNextPC());
								CancelCombat(GetNextPC());
								AssignCommand(GetFirstPC(), ClearAllActions());
								AssignCommand(GetFirstPC(), ActionWait(1.0));
								if (!GetLocalBoolean(OBJECT_SELF, 50)) {
									SetLocalBoolean(OBJECT_SELF, 50, 1);
									DelayCommand(1.0, ClearAllActions());
									DelayCommand(1.0, ChangeToStandardFaction(OBJECT_SELF, 5));
									DelayCommand(1.0, ActionStartConversation(GetFirstPC(), "atrend3", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
									DelayCommand(1.0, SetLocalBoolean(OBJECT_SELF, 50, 0));
								}
							}
						}
						else {
							if (int1 == 1007) {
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
											if (int1 == 1011) {
											}
											else {
												if (int1 == HOSTILE_RETREAT) {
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
