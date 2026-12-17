#include "k_inc_generic"
#include "k_inc_utility"
#include "k_inc_glob_party"

void StartHandmaidenFight(object oOpponent) {
	DelayCommand(0.5, AssignCommand(oOpponent, ActionAttack(GetFirstPC(), 0)));
	DelayCommand(0.5, ChangeToStandardFaction(oOpponent, 1));
	DelayCommand(0.6, GN_DetermineCombatRound(OBJECT_INVALID));
	SetMinOneHP(oOpponent, 1);
}

void main() {
	object oPC = GetFirstPC();
	object oHandmaiden;
	object oUnused;
	int nParam1 = GetScriptParameter(1);
	oHandmaiden = GetObjectByTag("Handmaiden", 0);
	SetLocalBoolean(oHandmaiden, 26, 0);
	SetLocalBoolean(oHandmaiden, 27, 0);
	SetLocalBoolean(oHandmaiden, 29, 0);
	SetLocalBoolean(oHandmaiden, 28, 1);
	int nNPC = 0;
	SetMinOneHP(oPC, 1);
	switch (nParam1) {
		case 0:
			SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
			SetGlobalFadeIn(0.5, 2.0, 0.0, 0.0, 0.0);
			{
				object oCargoDoor = GetObjectByTag("CargoDoor", 0);
				AssignCommand(oCargoDoor, ActionCloseDoor(oCargoDoor));
				SetLocked(oCargoDoor, 1);
				nNPC = 0;
				while ((nNPC < 12)) {
					ChangeToStandardFaction(GetObjectByTag(GetNPCTag(nNPC), 0), 5);
					(nNPC++);
				}
				AssignCommand(oPC, ActionJumpToObject(GetObjectByTag("WP_HANDFIGHT_PC", 0), 1));
				AssignCommand(oPC, ClearAllEffects());
				GiveItem(GetItemInSlot(5, oPC), oPC);
				GiveItem(GetItemInSlot(4, oPC), oPC);
				GiveItem(GetItemInSlot(1, oPC), oPC);
				AurPostString("a_hand_fight: disarming handmaiden..", 6, 6, 3.0);
				object oFighter = GetObjectByTag("Handmaiden", 0);
				AssignCommand(oFighter, ActionJumpToObject(GetObjectByTag("WP_HANDFIGHT_HAND", 0), 1));
				AssignCommand(oFighter, ClearAllEffects());
				GiveItem(GetItemInSlot(5, oFighter), oPC);
				GiveItem(GetItemInSlot(4, oFighter), oPC);
				GiveItem(GetItemInSlot(1, oFighter), oFighter);
				DelayCommand(1.9, StartHandmaidenFight(oHandmaiden));
			}
			break;
	}
}
