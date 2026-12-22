#include "k_inc_ai_base"

void GN_OldDetermineCombatRound(object oIntruder) {
	GN_MyPrintString("");
	GN_MyPrintString(("GENERIC DEBUG *************** START DETERMINE COMBAT ROUND " + GN_ReturnDebugName(OBJECT_SELF)));
	if ((IsObjectPartyMember(OBJECT_SELF) && GetCombatActionsPending(OBJECT_SELF))) {
		return;
	}
	GN_SetLastRoundData();
	{
		int nStyle = GetPartyAIStyle();
		int nNPCStyle = GetNPCAIStyle(OBJECT_SELF);
		GN_MyPrintString(("GENERIC DEBUG *************** AI STYLE = " + GN_ReturnAIStyle(OBJECT_SELF)));
		if (((((!GN_GetSpawnInCondition(SW_FLAG_COMMONER_BEHAVIOR)) && (!GN_GetSpawnInCondition(SW_FLAG_SPECTATOR_STATE))) && (!GN_GetSpawnInCondition(SW_FLAG_AI_OFF))) && (!GetUserActionsPending()))) {
			if (((GetPartyMemberByIndex(0) != OBJECT_SELF) && (!GetPlayerRestrictMode(OBJECT_SELF)))) {
				if (((IsObjectPartyMember(OBJECT_SELF) && (!GetPlayerRestrictMode(OBJECT_SELF))) || (!IsObjectPartyMember(OBJECT_SELF)))) {
					if ((nNPCStyle == 2)) {
						if (GetIsObjectValid(oIntruder)) {
							ClearAllActions();
							ActionAttack(oIntruder, 0);
							return;
						}
						else {
							object oNearest = GetNearestCreature(3, 1, OBJECT_SELF, 1, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF);
							if (GetIsObjectValid(oNearest)) {
								ClearAllActions();
								ActionAttack(oNearest, 0);
								return;
							}
						}
						return;
					}
					if ((GN_ActivateForceField() == 1)) {
						GN_MyPrintString("GENERIC DEBUG *************** Terminating AI from Shields");
						return;
					}
					if ((GN_ActivateResistances() == 1)) {
						return;
					}
					if ((GN_GetSpawnInCondition(SW_FLAG_MALAK_AI_ON) == 1)) {
						if ((GN_OldRunMalakAIRoutine() == 1)) {
							return;
						}
					}
					if ((GN_GetSpawnInCondition(SW_FLAG_BOSS_AI) == 1)) {
						if ((GN_OldRunBossAIRoutine(oIntruder) == 1)) {
							return;
						}
					}
					if ((nNPCStyle == 6)) {
						GN_OldRunHealerAIRoutine(oIntruder);
						return;
					}
					if ((nNPCStyle == 7)) {
						if (GN_RunSkirmishAIRoutine(oIntruder)) {
							return;
						}
					}
					if (((nNPCStyle == 0) || (nNPCStyle == 7))) {
						if ((GN_OldRunDefaultAIRoutine(oIntruder) == 1)) {
							return;
						}
					}
					else {
						if ((nNPCStyle == 4)) {
							if ((GN_OldRunGrenadeAIRoutine(oIntruder) == 1)) {
								return;
							}
						}
						else {
							if ((nNPCStyle == 5)) {
								if ((GN_CheckRangeFromLeader(10.0) == 1)) {
									return;
								}
								if ((GN_OldRunJediSupportAIRoutine(oIntruder) == 1)) {
									return;
								}
							}
							else {
								if ((nNPCStyle == 8)) {
									if ((GN_RunTurtleAIRoutine(oIntruder) == 1)) {
										return;
									}
								}
								else {
									if ((nNPCStyle == 9)) {
										if ((GN_OldRunDefaultAIRoutine(oIntruder) == 1)) {
											return;
										}
									}
									else {
										if ((nNPCStyle == 10)) {
											if ((GN_CheckRangeFromLeader(5.0) == 1)) {
												return;
											}
											GN_OldRunDefaultAIRoutine(oIntruder);
											return;
										}
										else {
											if ((nNPCStyle == 11)) {
												if ((GN_CheckRangeFromLeader(10.0) == 1)) {
													return;
												}
												GN_OldRunRangedSupportAIRoutine(oIntruder);
												return;
											}
											else {
												if ((nNPCStyle == 12)) {
													GN_OldRunRangedSupportAIRoutine(oIntruder);
													return;
												}
												else {
													if ((nNPCStyle == 13)) {
														if (GN_IsJedi(OBJECT_SELF)) {
															GN_OldRunJediSupportAIRoutine(oIntruder);
														}
														else {
															GN_OldRunGrenadeAIRoutine(oIntruder);
														}
														return;
													}
													else {
														if ((nNPCStyle == 14)) {
															if ((GN_CheckRangeFromOwner(2.0) == 1)) {
																return;
															}
															GN_OldRunDefaultPuppetAIRoutine(oIntruder);
															return;
														}
														else {
															if ((nNPCStyle == 15)) {
																if ((GN_RunMonsterPowersAIRoutine(oIntruder) == 1)) {
																	return;
																}
																else {
																	GN_OldRunDefaultAIRoutine(oIntruder);
																}
															}
															else {
																if ((GN_OldRunDefaultAIRoutine(oIntruder) == 1)) {
																	return;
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
		}
		if (GN_DoPostDCRChecks()) {
			GN_MyPrintString("GENERIC DEBUG *************** DETERMINE COMBAT ROUND END");
		}
		GN_MyPrintString("GENERIC DEBUG *************** WARNING DETERMINE COMBAT ROUND FAILURE");
	}
}

//::///////////////////////////////////////////////
//:: Healer AI Routine
//:: Copyright (c) 2004 Obsidian Entertainment
//:://////////////////////////////////////////////
/*
Creatures using this AI do NOT FIGHT no matter
what. Instead, they run around looking for
anyone that is 'friendly' to their faction and
healing them as long as combat is going on.
Outside of combat, they'll keep healing until
no allies are nearby that need healing.
They do not heal themselves.
Currently, they restore 25% of their patient's
HP.

*/
//:://////////////////////////////////////////////
//:: Created By: R.Taylor
//:: Created On: 03/18/04
//:://////////////////////////////////////////////
