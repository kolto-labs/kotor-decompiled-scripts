#include "k_inc_generic"
#include "k_inc_debug"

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
							object oPC = GetFirstPC();
							object oNearestSta_plc_captive2 = GetNearestObjectByTag("sta_plc_captive2", OBJECT_SELF, 1);
							object oNearestSta_plc_captive3 = GetNearestObjectByTag("sta_plc_captive3", OBJECT_SELF, 1);
							object oNearestSta_plc_captive4 = GetNearestObjectByTag("sta_plc_captive4", OBJECT_SELF, 1);
							object oNearestSta_plc_captive5 = GetNearestObjectByTag("sta_plc_captive5", OBJECT_SELF, 1);
							object oNearestSta_plc_captive6 = GetNearestObjectByTag("sta_plc_captive6", OBJECT_SELF, 1);
							object oNearestSta_plc_captive7 = GetNearestObjectByTag("sta_plc_captive7", OBJECT_SELF, 1);
							object oNearestSta_plc_captive8 = GetNearestObjectByTag("sta_plc_captive8", OBJECT_SELF, 1);
							int nCurHP = GetCurrentHitPoints(OBJECT_SELF);
							if (((GetGlobalNumber("STA_MALAK_TALK") == 2) && (nCurHP == 1))) {
								if ((GetIsObjectValid(oNearestSta_plc_captive2) && (GetGlobalNumber("STA_MALAK_JEDI") <= 1))) {
									ActionMoveToObject(oNearestSta_plc_captive2, 1, 1.0);
									ActionCastFakeSpellAtObject(15, oNearestSta_plc_captive2, 0);
									int nMaxHP = GetMaxHitPoints(OBJECT_SELF);
									int nCurrentHP = GetCurrentHitPoints(OBJECT_SELF);
									effect efHeal = EffectHeal((nMaxHP - nCurrentHP));
									ApplyEffectToObject(0, efHeal, OBJECT_SELF, 0.0);
									int nMaxFP = GetMaxForcePoints(OBJECT_SELF);
									int nCurFP = GetCurrentForcePoints(OBJECT_SELF);
									effect eHealFP = EffectHealForcePoints((nMaxFP - nCurFP));
									ApplyEffectToObject(0, eHealFP, OBJECT_SELF, 0.0);
									AssignCommand(oNearestSta_plc_captive2, ActionPlayAnimation(201, 1.0, 0.0));
									SetGlobalNumber("STA_MALAK_JEDI", 2);
								}
								else {
									if ((GetIsObjectValid(oNearestSta_plc_captive3) && (GetGlobalNumber("STA_MALAK_JEDI") <= 2))) {
										ActionMoveToObject(oNearestSta_plc_captive3, 1, 1.0);
										ActionCastFakeSpellAtObject(15, oNearestSta_plc_captive3, 0);
										int int18 = GetMaxHitPoints(OBJECT_SELF);
										int int20 = GetCurrentHitPoints(OBJECT_SELF);
										effect eHeal = EffectHeal((int18 - int20));
										ApplyEffectToObject(0, eHeal, OBJECT_SELF, 0.0);
										int int22 = GetMaxForcePoints(OBJECT_SELF);
										int nCurrentFP = GetCurrentForcePoints(OBJECT_SELF);
										effect effect7 = EffectHealForcePoints((int22 - nCurrentFP));
										ApplyEffectToObject(0, effect7, OBJECT_SELF, 0.0);
										AssignCommand(oNearestSta_plc_captive3, ActionPlayAnimation(201, 1.0, 0.0));
										SetGlobalNumber("STA_MALAK_JEDI", 3);
									}
									else {
										if ((GetIsObjectValid(oNearestSta_plc_captive4) && (GetGlobalNumber("STA_MALAK_JEDI") <= 3))) {
											ActionMoveToObject(oNearestSta_plc_captive4, 1, 1.0);
											ActionCastFakeSpellAtObject(15, oNearestSta_plc_captive4, 0);
											int int28 = GetMaxHitPoints(OBJECT_SELF);
											int int30 = GetCurrentHitPoints(OBJECT_SELF);
											effect effect9 = EffectHeal((int28 - int30));
											ApplyEffectToObject(0, effect9, OBJECT_SELF, 0.0);
											int int32 = GetMaxForcePoints(OBJECT_SELF);
											int int34 = GetCurrentForcePoints(OBJECT_SELF);
											effect effect11 = EffectHealForcePoints((int32 - int34));
											ApplyEffectToObject(0, effect11, OBJECT_SELF, 0.0);
											AssignCommand(oNearestSta_plc_captive4, ActionPlayAnimation(201, 1.0, 0.0));
											SetGlobalNumber("STA_MALAK_JEDI", 4);
										}
										else {
											if ((GetIsObjectValid(oNearestSta_plc_captive5) && (GetGlobalNumber("STA_MALAK_JEDI") <= 4))) {
												ActionMoveToObject(oNearestSta_plc_captive5, 1, 1.0);
												ActionCastFakeSpellAtObject(15, oNearestSta_plc_captive5, 0);
												int int38 = GetMaxHitPoints(OBJECT_SELF);
												int int40 = GetCurrentHitPoints(OBJECT_SELF);
												effect effect13 = EffectHeal((int38 - int40));
												ApplyEffectToObject(0, effect13, OBJECT_SELF, 0.0);
												int int42 = GetMaxForcePoints(OBJECT_SELF);
												int int44 = GetCurrentForcePoints(OBJECT_SELF);
												effect effect15 = EffectHealForcePoints((int42 - int44));
												ApplyEffectToObject(0, effect15, OBJECT_SELF, 0.0);
												AssignCommand(oNearestSta_plc_captive5, ActionPlayAnimation(201, 1.0, 0.0));
												SetGlobalNumber("STA_MALAK_JEDI", 5);
											}
											else {
												if ((GetIsObjectValid(oNearestSta_plc_captive6) && (GetGlobalNumber("STA_MALAK_JEDI") <= 5))) {
													ActionMoveToObject(oNearestSta_plc_captive6, 1, 1.0);
													ActionCastFakeSpellAtObject(15, oNearestSta_plc_captive6, 0);
													int int48 = GetMaxHitPoints(OBJECT_SELF);
													int int50 = GetCurrentHitPoints(OBJECT_SELF);
													effect effect17 = EffectHeal((int48 - int50));
													ApplyEffectToObject(0, effect17, OBJECT_SELF, 0.0);
													int int52 = GetMaxForcePoints(OBJECT_SELF);
													int int54 = GetCurrentForcePoints(OBJECT_SELF);
													effect effect19 = EffectHealForcePoints((int52 - int54));
													ApplyEffectToObject(0, effect19, OBJECT_SELF, 0.0);
													AssignCommand(oNearestSta_plc_captive6, ActionPlayAnimation(201, 1.0, 0.0));
													SetGlobalNumber("STA_MALAK_JEDI", 6);
												}
												else {
													if ((GetIsObjectValid(oNearestSta_plc_captive7) && (GetGlobalNumber("STA_MALAK_JEDI") <= 6))) {
														ActionMoveToObject(oNearestSta_plc_captive7, 1, 1.0);
														ActionCastFakeSpellAtObject(15, oNearestSta_plc_captive7, 0);
														int int58 = GetMaxHitPoints(OBJECT_SELF);
														int int60 = GetCurrentHitPoints(OBJECT_SELF);
														effect effect21 = EffectHeal((int58 - int60));
														ApplyEffectToObject(0, effect21, OBJECT_SELF, 0.0);
														int int62 = GetMaxForcePoints(OBJECT_SELF);
														int int64 = GetCurrentForcePoints(OBJECT_SELF);
														effect effect23 = EffectHealForcePoints((int62 - int64));
														ApplyEffectToObject(0, effect23, OBJECT_SELF, 0.0);
														AssignCommand(oNearestSta_plc_captive7, ActionPlayAnimation(201, 1.0, 0.0));
														SetGlobalNumber("STA_MALAK_JEDI", 7);
													}
													else {
														if ((GetIsObjectValid(oNearestSta_plc_captive8) && (GetGlobalNumber("STA_MALAK_JEDI") <= 7))) {
															ActionMoveToObject(oNearestSta_plc_captive8, 1, 1.0);
															ActionCastFakeSpellAtObject(15, oNearestSta_plc_captive8, 0);
															int int68 = GetMaxHitPoints(OBJECT_SELF);
															int int70 = GetCurrentHitPoints(OBJECT_SELF);
															effect effect25 = EffectHeal((int68 - int70));
															ApplyEffectToObject(0, effect25, OBJECT_SELF, 0.0);
															int int72 = GetMaxForcePoints(OBJECT_SELF);
															int int74 = GetCurrentForcePoints(OBJECT_SELF);
															effect effect27 = EffectHealForcePoints((int72 - int74));
															ApplyEffectToObject(0, effect27, OBJECT_SELF, 0.0);
															AssignCommand(oNearestSta_plc_captive8, ActionPlayAnimation(201, 1.0, 0.0));
															SetGlobalNumber("STA_MALAK_JEDI", 8);
														}
														else {
															SurrenderToEnemies();
															DelayCommand(1.0, ActionStartConversation(oPC, "", 0, 0, 0, "", "", "", "", "", ""));
														}
													}
												}
											}
										}
									}
								}
							}
							else {
								if (((GetGlobalNumber("STA_MALAK_TALK") == 1) && (nCurHP <= 70))) {
									SurrenderToEnemies();
									DelayCommand(1.0, ActionStartConversation(oPC, "", 0, 0, 0, "", "", "", "", "", ""));
								}
							}
						}
						else {
							if ((nUser == 1007)) {
								SetGlobalBoolean("STA_MALAK_DEAD", 1);
								object oK45_door_malak = GetObjectByTag("k45_door_malak", 0);
								SetLocked(oK45_door_malak, 0);
								object object19 = GetFirstPC();
								if (((GetGlobalNumber("G_FinalChoice") == 1) && (GetGender(object19) != 1))) {
									Db_PostString("GAME OVER", 10, 10, 5.0);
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
