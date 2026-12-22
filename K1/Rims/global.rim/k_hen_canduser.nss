#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
		if ((!GetIsInCombat(OBJECT_SELF))) {
			GN_SetSpawnInCondition(SW_CANDEROUS_COMBAT_REGEN, 1);
		}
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
								if (GN_GetSpawnInCondition(SW_CANDEROUS_COMBAT_REGEN)) {
									effect efResurrect = EffectResurrection();
									float float1 = IntToFloat(GetMaxHitPoints(OBJECT_SELF));
									float1 = ((float1 / 100.0) * 2.0);
									int int6 = FloatToInt(float1);
									if ((int6 < 1)) {
										(int6 == 1);
									}
									effect efRegen = EffectRegenerate(int6, 42.0);
									effect efAbilityInc = EffectAbilityIncrease(2, 2);
									effect effect7 = EffectAbilityIncrease(0, 2);
									effect efAttackInc = EffectAttackIncrease(2, 0);
									effect efDamageInc = EffectDamageIncrease(2, 8);
									effect effect13 = EffectLinkEffects(efRegen, efAbilityInc);
									effect effect15 = EffectLinkEffects(effect7, efAttackInc);
									effect13 = EffectLinkEffects(effect13, efDamageInc);
									effect13 = EffectLinkEffects(effect13, effect15);
									DelayCommand(12.0, ApplyEffectToObject(0, efResurrect, OBJECT_SELF, 0.0));
									ApplyEffectToObject(1, effect13, OBJECT_SELF, 42.0);
									GN_SetSpawnInCondition(SW_CANDEROUS_COMBAT_REGEN, 0);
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
