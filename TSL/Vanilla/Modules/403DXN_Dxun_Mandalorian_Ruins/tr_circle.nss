#include "k_inc_generic"

// Prototypes
void sub5();
void sub3();
object sub2(int intParam1);
void sub1();

void sub5() {
	object oCircleMandalorian;
	object object2;
	oCircleMandalorian = GetObjectByTag("CircleMandalorian", 0);
	object2 = GetObjectByTag("CircleMandalorian", 1);
	if (GetLocalBoolean(oCircleMandalorian, 55)) {
		SetLockOrientationInDialog(oCircleMandalorian, 1);
		SetLockOrientationInDialog(object2, 1);
		AssignCommand(oCircleMandalorian, ActionWait(9.0));
		AssignCommand(object2, ActionWait(9.0));
		AssignCommand(oCircleMandalorian, ActionMoveToObject(GetObjectByTag("wp_circle_fighter1", 0), 0, 1.0));
		AssignCommand(object2, ActionMoveToObject(GetObjectByTag("wp_circle_fighter2", 0), 0, 1.0));
		AssignCommand(oCircleMandalorian, ActionDoCommand(ChangeToStandardFaction(oCircleMandalorian, 22)));
		AssignCommand(object2, ActionDoCommand(ChangeToStandardFaction(object2, 22)));
		DelayCommand(16.0, AssignCommand(oCircleMandalorian, ActionAttack(object2, 0)));
		DelayCommand(16.0, AssignCommand(object2, ActionAttack(oCircleMandalorian, 0)));
		SetLocalBoolean(oCircleMandalorian, 55, 0);
		SetLocalBoolean(object2, 55, 0);
	}
}

void sub3() {
	int int1;
	string string1;
	int nGlobal;
	object object1;
	int1 = 0;
	while (int1 < GetGlobalNumber("403DXN_Battle_CNPCs")) {
		nGlobal = GetGlobalNumber(("403DXN_Battle_CNPC" + IntToString(int1)));
		switch (nGlobal) {
			case 4:
				string1 = "handmaiden";
				break;
			case 3:
				string1 = "g0t0";
				break;
			case 2:
				string1 = "cand";
				break;
			case 1:
				string1 = "BaoDur";
				break;
			case 5:
				string1 = "hk47";
				break;
			case 0:
				string1 = "atton";
				break;
			case 6:
				string1 = "kreia";
				break;
			case 8:
				string1 = "t3m4";
				break;
			case 9:
				string1 = "VisasMarr";
				break;
			case 7:
				string1 = "mira";
				break;
			case 10:
				string1 = "hanharr";
				break;
			case 11:
				string1 = "disciple";
				break;
		}
		object1 = GetObjectByTag(string1, 0);
		AddPartyMember(nGlobal, object1);
		SetCommandable(1, object1);
		ChangeToStandardFaction(object1, 2);
		AssignCommand(object1, ClearAllActions());
		AssignCommand(object1, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 0));
		(int1++);
	}
}

object sub2(int intParam1) {
	object oNpc_bralor;
	object oRWeapItem;
	object object3;
	object oPC = GetFirstPC();
	int int1;
	int int2 = 0;
	int nGlobal = GetGlobalNumber("403DXN_Battle_Circle");
	switch (nGlobal) {
		case 0:
			oNpc_bralor = GetObjectByTag("npc_davrel", 0);
			if (intParam1 == 0) {
				int1 = 20;
			}
			else {
				int1 = 25;
			}
			int2 = 1;
			break;
		case 1:
			oNpc_bralor = GetObjectByTag("npc_kex", 0);
			DestroyObject(GetItemInSlot(4, oNpc_bralor), 0.0, 0, 0.0, 0);
			oRWeapItem = GetItemInSlot(4, oPC);
			if (GetTag(oRWeapItem) == "pl_sword") {
				DestroyObject(oRWeapItem, 0.0, 0, 0.0, 0);
			}
			if (intParam1 == 0) {
				int1 = 30;
			}
			else {
				int1 = 35;
			}
			break;
		case 2:
			oNpc_bralor = GetObjectByTag("npc_tagren", 0);
			if (intParam1 == 0) {
				int1 = 40;
			}
			else {
				int1 = 45;
			}
			int2 = 1;
			break;
		case 3:
			oNpc_bralor = GetObjectByTag("npc_kelborn", 0);
			DestroyObject(GetItemInSlot(4, oNpc_bralor), 0.0, 0, 0.0, 0);
			oRWeapItem = GetItemInSlot(4, oPC);
			if (GetTag(oRWeapItem) == "pl_sword") {
				DestroyObject(oRWeapItem, 0.0, 0, 0.0, 0);
			}
			if (intParam1 == 0) {
				int1 = 50;
			}
			else {
				int1 = 55;
			}
			int2 = 1;
			break;
		case 4:
			oNpc_bralor = GetObjectByTag("npc_bralor", 0);
			if (intParam1 == 0) {
				int1 = 60;
			}
			else {
				int1 = 90;
			}
			int2 = 1;
			break;
	}
	AddJournalQuestEntry("battle_circle", int1, 0);
	if (int2) {
		DelayCommand(2.1, AssignCommand(oNpc_bralor, ActionMoveToLocation(GetGlobalLocation("403DXN_Duel_Start"), 0)));
		DelayCommand(2.1, AssignCommand(oNpc_bralor, ActionDoCommand(SetFacing(GetFacingFromLocation(GetGlobalLocation("403DXN_Duel_Start"))))));
	}
	else {
		DelayCommand(2.1, AssignCommand(oNpc_bralor, ActionJumpToLocation(GetGlobalLocation("403DXN_Duel_Start"))));
	}
	if (intParam1) {
		ApplyEffectToObject(0, EffectHeal((GetMaxHitPoints(OBJECT_SELF) / 2)), oNpc_bralor, 0.0);
	}
	SetMinOneHP(oPC, 0);
	SetAreaUnescapable(0);
	SetForfeitConditions(0);
	sub3();
	return oNpc_bralor;
}

void sub1() {
	object oNpc_mandy_sarge = sub2(1);
	object oPC = GetFirstPC();
	int nGlobal = GetGlobalNumber("403DXN_Battle_Circle");
	SetLocalBoolean(oNpc_mandy_sarge, 41, 1);
	oNpc_mandy_sarge = GetObjectByTag("npc_mandy_sarge", 0);
	SetLocalBoolean(oNpc_mandy_sarge, 50, 0);
	SetLocalBoolean(oNpc_mandy_sarge, 51, 1);
	SetLocalBoolean(oNpc_mandy_sarge, 52, 1);
	SetGlobalNumber("403DXN_Battle_Circle", (nGlobal + 1));
	AurPostString("Victory!", 5, 5, 5.0);
	DelayCommand(1.0, AssignCommand(oNpc_mandy_sarge, ClearAllActions()));
	DelayCommand(1.1, AssignCommand(oNpc_mandy_sarge, ActionStartConversation(oPC, "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
}

void main() {
	object oExiting = GetExitingObject();
	if (GetIsPartyLeader(oExiting)) {
		return;
	}
	object oNpc_mandy_sarge = GetObjectByTag("npc_mandy_sarge", 0);
	if (GetLocalBoolean(oNpc_mandy_sarge, 50)) {
		int nGlobal = GetGlobalNumber("403DXN_Battle_Circle");
		switch (nGlobal) {
			case 0:
				if (GetTag(oExiting) != "npc_davrel") {
					return;
				}
				break;
			case 1:
				if (GetTag(oExiting) != "npc_kex") {
					return;
				}
				break;
			case 2:
				if (GetTag(oExiting) != "npc_tagren") {
					return;
				}
				break;
			case 3:
				if (GetTag(oExiting) != "npc_kelborn") {
					return;
				}
				break;
			case 4:
				if (GetTag(oExiting) != "npc_bralor") {
					return;
				}
				break;
		}
		AurPostString("Exiting...", 5, 5, 5.0);
		SetLocalBoolean(oExiting, 46, 1);
		GiveXPToCreature(GetFirstPC(), ((GetLevelByPosition(1, oExiting) - 1) * 50));
		AssignCommand(oExiting, SurrenderToEnemies());
		CancelCombat(GetFirstPC());
		AssignCommand(oExiting, NoClicksFor(1.2));
		ChangeToStandardFaction(oExiting, 5);
		if (GetTag(oExiting) == "npc_davrel") {
			SetGlobalNumber("402DXN_Davrel_Fate", 1);
		}
		sub1();
		sub5();
	}
}
