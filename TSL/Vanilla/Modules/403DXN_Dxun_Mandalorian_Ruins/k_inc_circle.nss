#include "k_inc_generic"

void RestoreBattleCircleParty() {
	int nIndex;
	string sTag;
	int nNPC;
	object oNPC;
	nIndex = 0;
	while ((nIndex < GetGlobalNumber("403DXN_Battle_CNPCs"))) {
		nNPC = GetGlobalNumber(("403DXN_Battle_CNPC" + IntToString(nIndex)));
		switch (nNPC) {
			case 4:
				sTag = "handmaiden";
				break;
			case 3:
				sTag = "g0t0";
				break;
			case 2:
				sTag = "cand";
				break;
			case 1:
				sTag = "BaoDur";
				break;
			case 5:
				sTag = "hk47";
				break;
			case 0:
				sTag = "atton";
				break;
			case 6:
				sTag = "kreia";
				break;
			case 8:
				sTag = "t3m4";
				break;
			case 9:
				sTag = "VisasMarr";
				break;
			case 7:
				sTag = "mira";
				break;
			case 10:
				sTag = "hanharr";
				break;
			case 11:
				sTag = "disciple";
				break;
		}
		oNPC = GetObjectByTag(sTag, 0);
		AddPartyMember(nNPC, oNPC);
		SetCommandable(1, oNPC);
		ChangeToStandardFaction(oNPC, 2);
		AssignCommand(oNPC, ClearAllActions());
		AssignCommand(oNPC, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 0));
		(nIndex++);
	}
}

object CircleCommon(int bVictory) {
	object oOpponent;
	object oRWeapItem;
	object oUnused;
	object oPC = GetFirstPC();
	int nJournalEntry;
	int bWalkBack = 0;
	int nDuel = GetGlobalNumber("403DXN_Battle_Circle");
	switch (nDuel) {
		case 0:
			oOpponent = GetObjectByTag("npc_davrel", 0);
			if ((bVictory == 0)) {
				nJournalEntry = 20;
			}
			else {
				nJournalEntry = 25;
			}
			bWalkBack = 1;
			break;
		case 1:
			oOpponent = GetObjectByTag("npc_kex", 0);
			DestroyObject(GetItemInSlot(4, oOpponent), 0.0, 0, 0.0, 0);
			oRWeapItem = GetItemInSlot(4, oPC);
			if ((GetTag(oRWeapItem) == "pl_sword")) {
				DestroyObject(oRWeapItem, 0.0, 0, 0.0, 0);
			}
			if ((bVictory == 0)) {
				nJournalEntry = 30;
			}
			else {
				nJournalEntry = 35;
			}
			break;
		case 2:
			oOpponent = GetObjectByTag("npc_tagren", 0);
			if ((bVictory == 0)) {
				nJournalEntry = 40;
			}
			else {
				nJournalEntry = 45;
			}
			bWalkBack = 1;
			break;
		case 3:
			oOpponent = GetObjectByTag("npc_kelborn", 0);
			DestroyObject(GetItemInSlot(4, oOpponent), 0.0, 0, 0.0, 0);
			oRWeapItem = GetItemInSlot(4, oPC);
			if ((GetTag(oRWeapItem) == "pl_sword")) {
				DestroyObject(oRWeapItem, 0.0, 0, 0.0, 0);
			}
			if ((bVictory == 0)) {
				nJournalEntry = 50;
			}
			else {
				nJournalEntry = 55;
			}
			bWalkBack = 1;
			break;
		case 4:
			oOpponent = GetObjectByTag("npc_bralor", 0);
			if ((bVictory == 0)) {
				nJournalEntry = 60;
			}
			else {
				nJournalEntry = 90;
			}
			bWalkBack = 1;
			break;
	}
	AddJournalQuestEntry("battle_circle", nJournalEntry, 0);
	if (bWalkBack) {
		DelayCommand(2.1, AssignCommand(oOpponent, ActionMoveToLocation(GetGlobalLocation("403DXN_Duel_Start"), 0)));
		DelayCommand(2.1, AssignCommand(oOpponent, ActionDoCommand(SetFacing(GetFacingFromLocation(GetGlobalLocation("403DXN_Duel_Start"))))));
	}
	else {
		DelayCommand(2.1, AssignCommand(oOpponent, ActionJumpToLocation(GetGlobalLocation("403DXN_Duel_Start"))));
	}
	if (bVictory) {
		ApplyEffectToObject(0, EffectHeal((GetMaxHitPoints(OBJECT_SELF) / 2)), oOpponent, 0.0);
	}
	SetMinOneHP(oPC, 0);
	SetAreaUnescapable(0);
	SetForfeitConditions(0);
	RestoreBattleCircleParty();
	return oOpponent;
}

void ResetCircleSpectators() {
	object oCircleMandalorian;
	object oSecondSpectator;
	oCircleMandalorian = GetObjectByTag("CircleMandalorian", 0);
	oSecondSpectator = GetObjectByTag("CircleMandalorian", 1);
	if (GetLocalBoolean(oCircleMandalorian, 55)) {
		SetLockOrientationInDialog(oCircleMandalorian, 1);
		SetLockOrientationInDialog(oSecondSpectator, 1);
		AssignCommand(oCircleMandalorian, ActionWait(9.0));
		AssignCommand(oSecondSpectator, ActionWait(9.0));
		AssignCommand(oCircleMandalorian, ActionMoveToObject(GetObjectByTag("wp_circle_fighter1", 0), 0, 1.0));
		AssignCommand(oSecondSpectator, ActionMoveToObject(GetObjectByTag("wp_circle_fighter2", 0), 0, 1.0));
		AssignCommand(oCircleMandalorian, ActionDoCommand(ChangeToStandardFaction(oCircleMandalorian, 22)));
		AssignCommand(oSecondSpectator, ActionDoCommand(ChangeToStandardFaction(oSecondSpectator, 22)));
		DelayCommand(16.0, AssignCommand(oCircleMandalorian, ActionAttack(oSecondSpectator, 0)));
		DelayCommand(16.0, AssignCommand(oSecondSpectator, ActionAttack(oCircleMandalorian, 0)));
		SetLocalBoolean(oCircleMandalorian, 55, 0);
		SetLocalBoolean(oSecondSpectator, 55, 0);
	}
}

void WinBattleCircleDuel() {
	object oFighter = CircleCommon(1);
	object oPC = GetFirstPC();
	int nDuel = GetGlobalNumber("403DXN_Battle_Circle");
	SetLocalBoolean(oFighter, 41, 1);
	oFighter = GetObjectByTag("npc_mandy_sarge", 0);
	SetLocalBoolean(oFighter, 50, 0);
	SetLocalBoolean(oFighter, 51, 1);
	SetLocalBoolean(oFighter, 52, 1);
	SetGlobalNumber("403DXN_Battle_Circle", (nDuel + 1));
	AurPostString("Victory!", 5, 5, 5.0);
	DelayCommand(1.0, AssignCommand(oFighter, ClearAllActions()));
	DelayCommand(1.1, AssignCommand(oFighter, ActionStartConversation(oPC, "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
}

void LoseBattleCircleDuel() {
	object oFighter = CircleCommon(0);
	object oPC = GetFirstPC();
	SetLocalBoolean(oFighter, 40, 1);
	oFighter = GetObjectByTag("npc_mandy_sarge", 0);
	SetLocalBoolean(oFighter, 50, 0);
	SetLocalBoolean(oFighter, 51, 1);
	SetLocalBoolean(oFighter, 52, 0);
	DelayCommand(1.0, AssignCommand(oFighter, ClearAllActions()));
	DelayCommand(1.1, AssignCommand(oFighter, ActionStartConversation(oPC, "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
}
