#include "k_inc_generic"
#include "k_inc_utility"
#include "k_inc_debug"

void sub7(object objectParam1);
void sub3();

void sub7(object objectParam1) {
	UT_SetPlotBooleanFlag(objectParam1, SW_PLOT_BOOLEAN_10, 1);
}

void sub3() {
	if ((!GetIsConversationActive()) && (!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_03))) {
		ApplyEffectToObject(1, EffectHorrified(), OBJECT_SELF, 3.0);
	}
	else {
		ActionWait(3.0);
	}
	ActionDoCommand(sub3());
}

void main() {
	int int1 = GetUserDefinedEventNumber();
	if (int1 == 1001) {
		if (!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_04)) {
			UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_04, 1);
			sub3();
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
											if (int1 == 2000) {
												if (UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02)) {
													UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_03, 1);
													if ((GetDistanceBetween(OBJECT_SELF, GetFirstPC()) < 12.0) && (!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_10))) {
														object oNPC;
														int int6 = 0;
														while (int6 < GetPartyMemberCount()) {
															oNPC = GetPartyMemberByIndex(int6);
															CancelCombat(oNPC);
															(int6++);
														}
														Db_PostString("THANK YOU SIR", 5, 5, 5.0);
														ClearAllEffects();
														ClearAllActions();
														NoClicksFor(1.7);
														DelayCommand(1.5, UT_NPC_InitConversation(GetTag(OBJECT_SELF), "", OBJECT_INVALID));
													}
													sub7(OBJECT_SELF);
												}
												else {
													if (UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01)) {
														UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02, 1);
													}
													else {
														UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
													}
												}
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
