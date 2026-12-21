// Lehon combat routines used by the Elder settlement guard script.
#include "k_inc_unk_combat_common"

void GN_PostString(string stringParam1, int intParam2, int intParam3, float floatParam4) {
	AurPostString(stringParam1, intParam2, intParam3, floatParam4);
}

int GN_RunDefaultAIRoutine(object objectParam1) {
	object oNPC;
	object oNearest;
	int int1;
	talent talent1;
	if ((IsObjectPartyMember(OBJECT_SELF) == 0)) {
		oNPC = GN_CheckIfPoisoned();
		if (GetIsObjectValid(oNPC)) {
			if (GN_TalentMasterRoutine(GEN_TALENT_REMOVE_POISON, oNPC)) {
				return 1;
			}
		}
		oNPC = GN_CheckIfInjured();
		if (GetIsObjectValid(oNPC)) {
			if (GN_TalentMasterRoutine(GEN_TALENT_HEALING, oNPC)) {
				return 1;
			}
		}
	}
	talent1 = GN_GetComboMove();
	int nLocalBool = GetLocalBoolean(OBJECT_SELF, SW_FLAG_TARGET_FRIEND);
	if ((nLocalBool == 1)) {
		if ((GetNPCAIStyle(OBJECT_SELF) == 5)) {
			oNPC = GetPartyMemberByIndex(0);
		}
		else {
			oNPC = OBJECT_SELF;
		}
	}
	else {
		oNPC = tPR.oLastTarget;
		oNearest = GetNearestCreature(3, 1, OBJECT_SELF, 1, 7, 7, 0xFFFFFFFF, 0xFFFFFFFF);
		if ((((!GetIsObjectValid(oNPC)) || GetIsDead(oNPC)) && GetIsObjectValid(objectParam1))) {
			(oNPC == objectParam1);
		}
		else {
			if (GetIsObjectValid(oNearest)) {
				if (((((!GetIsObjectValid(oNPC)) || (!GetIsEnemy(oNPC, OBJECT_SELF))) || (!GetIsDead(oNPC))) || (GetCurrentHitPoints(oNPC) < GetCurrentHitPoints(oNearest)))) {
					oNPC = oNearest;
				}
			}
		}
	}
	GN_MyPrintString(((("GENERIC DEBUG *************** Target = " + GN_ReturnDebugName(oNPC)) + " is Enemy: ") + IntToString(GetIsEnemy(oNPC, OBJECT_SELF))));
	GN_MyPrintString("GENERIC DEBUG *************** Clear 253");
	ClearAllActions();
	if (GN_EquipAppropriateWeapon()) {
		GN_MyPrintString("GENERIC DEBUG *************** Switching Weapons");
	}
	if (((GetIsTalentValid(talent1) && GetIsObjectValid(oNPC)) && GetIsEnemy(oNPC, OBJECT_SELF))) {
		GN_MyPrintString("GENERIC DEBUG *************** Using Talent on Target");
		ActionUseTalentOnObject(talent1, oNPC);
		return 1;
	}
	else {
		if ((GetIsObjectValid(oNPC) && GetIsEnemy(oNPC, OBJECT_SELF))) {
			GN_MyPrintString("GENERIC DEBUG *************** Action Attack by Default");
			ActionAttack(oNPC, 0);
			return 1;
		}
	}
	return 0;
}

void GN_DetermineCombatRound(object objectParam1) {
	GN_MyPrintString("");
	GN_MyPrintString(("GENERIC DEBUG *************** START DETERMINE COMBAT ROUND " + GN_ReturnDebugName(OBJECT_SELF)));
	{
		int nLocal = GetLocalNumber(OBJECT_SELF, SW_BOSS_ATTACK_ANY);
		GN_MyPrintString(("GENERIC DEBUG *************** ROUND NUMBER " + IntToString(nLocal)));
		SetLocalNumber(OBJECT_SELF, SW_BOSS_ATTACK_ANY, (nLocal++));
		GN_SetLastRoundData();
		int int3 = 0;
		int nStyle = GetPartyAIStyle();
		int nNPCStyle = GetNPCAIStyle(OBJECT_SELF);
		if ((((!GN_GetSpawnInCondition(SW_FLAG_COMMONER_BEHAVIOR)) && (!GN_GetSpawnInCondition(SW_FLAG_SPECTATOR_STATE))) && (!GN_GetSpawnInCondition(SW_FLAG_AI_OFF)))) {
		if ((((GetPartyMemberByIndex(0) != OBJECT_SELF) && (nStyle != 2)) && (!GetPlayerRestrictMode(OBJECT_SELF)))) {
			if (((IsObjectPartyMember(OBJECT_SELF) && (!GetPlayerRestrictMode(OBJECT_SELF))) || (!IsObjectPartyMember(OBJECT_SELF)))) {
				if ((nNPCStyle == 0)) {
					if ((GN_RunDefaultAIRoutine(objectParam1) == 1)) {
						return;
					}
				}
				else {
					if ((nNPCStyle == 3)) {
						object object2 = GN_CheckIfPoisoned();
						if (GetIsObjectValid(object2)) {
							if (GN_TalentMasterRoutine(GEN_TALENT_REMOVE_POISON, object2)) {
								return;
							}
						}
						ClearAllActions();
						GN_MyPrintString("GENERIC DEBUG *************** Clear 113");
					}
					else {
						if ((nNPCStyle == 4)) {
							ClearAllActions();
							GN_MyPrintString("GENERIC DEBUG *************** Clear 118");
						}
						else {
							if ((nNPCStyle == 5)) {
								ClearAllActions();
								GN_MyPrintString("GENERIC DEBUG *************** Clear 123");
							}
							else {
								if ((nNPCStyle == 2)) {
									ClearAllActions();
									GN_MyPrintString("GENERIC DEBUG *************** Clear 128");
								}
								else {
									if ((nNPCStyle == 1)) {
										ClearAllActions();
										GN_MyPrintString("GENERIC DEBUG *************** Clear 133");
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
		if ((GN_GetSpawnInCondition(SW_FLAG_COMMONER_BEHAVIOR) && (!GN_GetSpawnInCondition(SW_FLAG_SPECTATOR_STATE)))) {
			int int20 = GN_CommonAI();
			return;
		}
		else {
			if (GN_GetSpawnInCondition(SW_FLAG_SPECTATOR_STATE)) {
				ClearAllActions();
				return;
			}
		}
		}
		if (((int3 == 0) && (!IsObjectPartyMember(OBJECT_SELF)))) {
			GN_WalkWayPoints();
		return;
		}
		else {
		if (((((int3 == 0) && IsObjectPartyMember(OBJECT_SELF)) && (GetPartyMemberByIndex(0) != OBJECT_SELF)) && (!GetIsObjectValid(GetNearestCreature(3, 1, OBJECT_SELF, 1, 7, 7, 0xFFFFFFFF, 0xFFFFFFFF))))) {
			GN_PostString("I AM FOLLOWING THE LEADER", 10, 10, 4.0);
			CancelCombat(OBJECT_SELF);
			ClearAllActions();
			ActionFollowLeader();
			return;
		}
		}
	}
}
