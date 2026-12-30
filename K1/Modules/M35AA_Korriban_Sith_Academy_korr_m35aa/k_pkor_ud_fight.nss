#include "k_inc_generic_v1"
#include "k_inc_utility"

void main() {
	int int1 = GetUserDefinedEventNumber();
	if (int1 == 1001) {
		object oKor35_studfight1 = GetObjectByTag("kor35_studfight1", 0);
		object oKor35_studfight2 = GetObjectByTag("kor35_studfight2", 0);
		if (((!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01)) && (!GetIsInConversation(OBJECT_SELF))) && (!GetGlobalBoolean("KOR_END_HOSTILE"))) {
			int nRandom = d3(1);
			if (nRandom == 1) {
				ClearAllActions();
				ActionDoCommand(UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1));
				ActionDoCommand(ChangeToStandardFaction(oKor35_studfight1, 2));
				ActionDoCommand(ChangeToStandardFaction(oKor35_studfight2, 4));
				ActionDoCommand(AssignCommand(oKor35_studfight1, GN_DetermineCombatRound(oKor35_studfight2)));
				ActionWait(6.0);
				ActionDoCommand(ChangeToStandardFaction(oKor35_studfight1, 5));
				ActionDoCommand(ChangeToStandardFaction(oKor35_studfight2, 5));
				ActionDoCommand(UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 0));
			}
			else {
				if (nRandom == 2) {
					ClearAllActions();
					ActionDoCommand(UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1));
					vector vPosition = GetPosition(oKor35_studfight1);
					ActionDoCommand(SetFacingPoint(vPosition));
					ActionDoCommand(ChangeToStandardFaction(oKor35_studfight1, 5));
					ActionDoCommand(ChangeToStandardFaction(oKor35_studfight2, 5));
					int int8 = (GetMaxHitPoints(oKor35_studfight1) - GetCurrentHitPoints(oKor35_studfight1));
					int int11 = (GetMaxHitPoints(oKor35_studfight2) - GetCurrentHitPoints(oKor35_studfight2));
					if (int8 > 0) {
						effect efHeal = EffectHeal(int8);
						ApplyEffectToObject(0, efHeal, oKor35_studfight1, 0.0);
					}
					if (int11 > 0) {
						effect effect3 = EffectHeal(int11);
						ApplyEffectToObject(0, effect3, oKor35_studfight2, 0.0);
					}
					ActionPlayAnimation(5, 1.0, 6.0);
					ActionDoCommand(UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 0));
				}
				else {
					if (nRandom == 3) {
						ClearAllActions();
						ActionDoCommand(UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1));
						vector struct4 = GetPosition(oKor35_studfight2);
						ActionDoCommand(ChangeToStandardFaction(oKor35_studfight1, 5));
						ActionDoCommand(ChangeToStandardFaction(oKor35_studfight2, 5));
						ActionDoCommand(SetFacingPoint(struct4));
						int int14 = (GetMaxHitPoints(oKor35_studfight1) - GetCurrentHitPoints(oKor35_studfight1));
						int int17 = (GetMaxHitPoints(oKor35_studfight2) - GetCurrentHitPoints(oKor35_studfight2));
						if (int14 > 0) {
							effect effect5 = EffectHeal(int14);
							ApplyEffectToObject(0, effect5, oKor35_studfight1, 0.0);
						}
						if (int17 > 0) {
							effect effect7 = EffectHeal(int17);
							ApplyEffectToObject(0, effect7, oKor35_studfight2, 0.0);
						}
						ActionPlayAnimation(5, 1.0, 6.0);
						ActionDoCommand(UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 0));
					}
				}
			}
		}
		else {
			ActionDoCommand(ChangeToStandardFaction(oKor35_studfight1, 5));
			ActionDoCommand(ChangeToStandardFaction(oKor35_studfight2, 5));
			ActionDoCommand(UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 0));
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
