#include "k_inc_tat_combat"
#include "k_inc_tat_dune_flags"

void GN_MyPrintShoutString(string sMessage) {
	if ((!ShipBuild())) {
		PrintString(sMessage);
	}
}

void GN_RespondToShout(object oShouter, int nShout, object oTarget) {
	GN_MyPrintShoutString("");
	GN_MyPrintShoutString(("GENERIC SHOUT DEBUG *************** Respond to Shout Started for " + GN_ReturnDebugName(OBJECT_SELF)));
	GN_MyPrintShoutString(("GENERIC SHOUT DEBUG *************** Intruder Object = " + GN_ReturnDebugName(oTarget)));
	{
		int nUnused;
		int nStyle = GetPartyAIStyle();
		int nNPCStyle = GetNPCAIStyle(OBJECT_SELF);
		if (((((GetLocalNumber(oShouter, SW_NUMBER_COMBAT_ZONE) == GetLocalNumber(OBJECT_SELF, SW_NUMBER_LAST_COMBO)) || (GetLocalNumber(oShouter, SW_NUMBER_COMBAT_ZONE) == 0)) || (GetLocalNumber(OBJECT_SELF, SW_NUMBER_COMBAT_ZONE) == 0)) || IsObjectPartyMember(OBJECT_SELF))) {
		if (((((!GN_GetSpawnInCondition(SW_FLAG_COMMONER_BEHAVIOR)) && (!GN_GetSpawnInCondition(SW_FLAG_SPECTATOR_STATE))) && (!GN_GetSpawnInCondition(SW_FLAG_AI_OFF))) && (!GetUserActionsPending()))) {
			GN_MyPrintShoutString("GENERIC SHOUT DEBUG *************** Check 1 Pass");
			if ((((nShout == 1) && GetIsFriend(oShouter, OBJECT_SELF)) && (oShouter != OBJECT_SELF))) {
				if ((((IsObjectPartyMember(OBJECT_SELF) && IsObjectPartyMember(oShouter)) && (GetSoloMode() == 0)) || (!IsObjectPartyMember(OBJECT_SELF)))) {
					GN_MyPrintShoutString("GENERIC SHOUT DEBUG *************** Check 2 Pass");
					if ((((!GetIsObjectValid(GetAttemptedAttackTarget())) && (!GetIsObjectValid(GetAttemptedSpellTarget()))) && (!GetIsObjectValid(GetAttackTarget(OBJECT_SELF))))) {
						GN_MyPrintShoutString("GENERIC SHOUT DEBUG *************** Check 3 Pass");
						if ((((GetPartyMemberByIndex(0) != OBJECT_SELF) && (nStyle != 2)) && (!GetPlayerRestrictMode(OBJECT_SELF)))) {
							GN_MyPrintShoutString("GENERIC SHOUT DEBUG *************** Check 3 Pass");
							if (((IsObjectPartyMember(OBJECT_SELF) && (!GetPlayerRestrictMode(OBJECT_SELF))) || (!IsObjectPartyMember(OBJECT_SELF)))) {
								GN_MyPrintShoutString("GENERIC SHOUT DEBUG *************** Check 5 Pass");
								GN_MyPrintShoutString(("GENERIC SHOUT DEBUG *************** Intruder = " + GN_ReturnDebugName(oTarget)));
								if (GetObjectSeen(oTarget, OBJECT_SELF)) {
									GN_MyPrintShoutString("GENERIC SHOUT DEBUG *************** Shout: Determine Combat Round");
									GN_MyPrintString("GENERIC SHOUT DEBUG *************** Shout Clear 1800");
									ClearAllActions();
									GN_DetermineCombatRound(oTarget);
								}
								else {
									if (GetIsObjectValid(oTarget)) {
										GN_MyPrintShoutString("GENERIC SHOUT DEBUG *************** Shout: Move To Intruder");
										GN_MyPrintString("GENERIC SHOUT DEBUG ***************= Shout Clear 1900");
										ClearAllActions();
										float fMoveDistance = 5.0;
										if (((GetDistanceBetween(OBJECT_SELF, oTarget) < 20.0) && (!GetObjectSeen(oTarget, OBJECT_SELF)))) {
											ActionMoveToObject(oTarget, 1, 2.0);
										}
										else {
											if ((GN_GetWeaponType(OBJECT_SELF) == 1)) {
												ActionMoveToObject(oTarget, 1, 4.0);
											}
											else {
												ActionMoveToObject(oTarget, 1, 15.0);
											}
										}
									}
									else {
										if (IsObjectPartyMember(OBJECT_SELF)) {
											oTarget = GetAttackTarget(oShouter);
											GN_MyPrintShoutString(("GENERIC SHOUT DEBUG *************** Attack Intruder = " + GN_ReturnDebugName(oTarget)));
											if (GetIsObjectValid(oTarget)) {
												GN_DetermineCombatRound(oTarget);
											}
											else {
												oTarget = GetSpellTarget(oShouter);
												GN_MyPrintShoutString(("GENERIC SHOUT DEBUG *************** Spell Intruder = " + GN_ReturnDebugName(oTarget)));
												if (GetIsObjectValid(oTarget)) {
													GN_DetermineCombatRound(oTarget);
												}
											}
										}
									}
								}
							}
							else {
								if ((((nShout == 15) && GetIsFriend(oShouter, OBJECT_SELF)) && (oShouter != OBJECT_SELF))) {
									if ((GetCurrentAction(OBJECT_SELF) == 65535)) {
										if (GetObjectSeen(oTarget, OBJECT_SELF)) {
											GN_MyPrintString("GENERIC SHOUT DEBUG *************** Clear 2000");
											ClearAllActions();
											GN_MyPrintShoutString(("GENERIC SHOUT DEBUG *************** Attack Intruder = " + GN_ReturnDebugName(oTarget)));
											GN_DetermineCombatRound(oTarget);
										}
										else {
											if (GetIsObjectValid(oTarget)) {
												GN_MyPrintString("GENERIC SHOUT DEBUG *************** Clear 2100");
												ClearAllActions();
												ActionMoveToObject(oTarget, 1, 5.0);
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
		else {
			if (GN_GetSpawnInCondition(SW_FLAG_SPECTATOR_STATE)) {
				GN_MyPrintString("GENERIC SHOUT DEBUG *************** Clear 2200");
				ClearAllActions();
				return;
			}
		}
		}
		GN_MyPrintShoutString("");
	}
}

void SetTanisShoutLocal(int bValue, object oTanis) {
	if (((bValue == 1) || (bValue == 0))) {
		UT_SetPlotBooleanFlag(oTanis, SW_PLOT_BOOLEAN_05, bValue);
	}
	return;
}

void main() {
	int nListenPattern = GetListenPatternNumber();
	if ((!GN_GetSpawnInCondition(SW_FLAG_AI_OFF))) {
		object oSpeaker = GetLastSpeaker();
		object oNearest;
		object oLastActor = GetLastHostileActor(oSpeaker);
		if ((((!GetIsObjectValid(oLastActor)) || GetIsDead(oLastActor)) || (!GetObjectSeen(oLastActor, oSpeaker)))) {
			if (GetCommandable(OBJECT_SELF)) {
				if ((nListenPattern == (-1))) {
					object oPC = GetFirstPC();
					object oTanis = GetObjectByTag("tat18_10tanis_01", 0);
					ClearAllActions();
					AssignCommand(oTanis, ClearAllActions());
					if ((UT_GetTalkedToBooleanFlag(oTanis) == 1)) {
						BeginConversation("", OBJECT_INVALID);
						return;
					}
					else {
						SetTanisShoutLocal(1, oTanis);
						AssignCommand(oTanis, ActionStartConversation(oTanis, "", 0, 0, 1, "", "", "", "", "", ""));
					}
				}
				else {
					if (((((nListenPattern != (-1)) && GetIsObjectValid(oSpeaker)) && (!GetIsPC(oSpeaker))) && GetIsFriend(oSpeaker, OBJECT_SELF))) {
						if ((nListenPattern >= 1)) {
							oNearest = GetLastHostileActor(oSpeaker);
							if ((!GetIsObjectValid(oNearest))) {
								oNearest = GetAttemptedAttackTarget();
								if ((!GetIsObjectValid(oNearest))) {
									oNearest = GetAttemptedSpellTarget();
									if ((!GetIsObjectValid(oNearest))) {
										oNearest = GetNearestCreature(3, 1, OBJECT_SELF, 1, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF);
										if ((!GetIsObjectValid(oNearest))) {
											GN_MyPrintString("GENERIC DEBUG *************** No Intruder Object For Shout");
											oNearest = OBJECT_INVALID;
										}
									}
								}
							}
						}
						GN_RespondToShout(oSpeaker, nListenPattern, oNearest);
					}
				}
			}
		}
	}
	if ((nListenPattern == (-1))) {
		ExecuteScript("k_def_dialbool", OBJECT_SELF, nListenPattern);
	}
	if (GN_GetSpawnInCondition(SW_FLAG_EVENT_ON_DIALOGUE)) {
		SignalEvent(OBJECT_SELF, EventUserDefined(1004));
	}
}
