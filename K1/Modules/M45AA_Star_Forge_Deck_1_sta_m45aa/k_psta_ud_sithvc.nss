#include "k_inc_generic_v1"
#include "k_inc_utility"

void main() {
	int int1 = GetUserDefinedEventNumber();
	if (int1 == 1001) {
		if (GetGlobalBoolean("STA_SITH_RUN")) {
			object oPC = GetFirstPC();
			if ((!GetIsInCombat(OBJECT_SELF)) && (GetDistanceToObject(oPC) > 10.0)) {
				ClearAllActions();
				ActionMoveToObject(oPC, 1, 1.0);
			}
			else {
				GN_DetermineCombatRound(oPC);
			}
		}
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
											if (int1 == HOSTILE_RETREAT) {
												UT_ReturnToBase("wp_homebase");
											}
											else {
												if (int1 == 451) {
													effect effect1 = EffectDamageForcePoints(GetMaxForcePoints(OBJECT_SELF));
													ApplyEffectToObject(0, effect1, OBJECT_SELF, 0.0);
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
