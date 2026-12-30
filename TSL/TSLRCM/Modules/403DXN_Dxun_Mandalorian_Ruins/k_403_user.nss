#include "k_inc_switch"
#include "k_inc_generic"

// Prototypes
void sub2();
object sub1(int intParam1);

void sub2() {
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

object sub1(int intParam1) {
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
	sub2();
	return oNpc_bralor;
}

void main() {
	int int1 = GetUserDefinedEventNumber();
	switch (int1) {
		case 4001:
			{
				object oNpc_mandy_sarge = GetObjectByTag("npc_mandy_sarge", 0);
				if (!GetIsObjectValid(oNpc_mandy_sarge)) {
				return;
				}
				SetLocalBoolean(oNpc_mandy_sarge, 40, 1);
				object object3 = sub1(0);
				AssignCommand(object3, SurrenderToEnemies());
				CancelCombat(GetFirstPC());
				ChangeToStandardFaction(object3, 5);
				NoClicksFor(1.2);
				DelayCommand(1.5, AssignCommand(oNpc_mandy_sarge, ActionStartConversation(GetFirstPC(), "", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
			}
			break;
		case 4444:
			if ((GetGlobalNumber("403DXN_Sith_Attack") == 0) || (GetGlobalNumber("403DXN_Sith_Attack") == 5)) {
				return;
			}
			{
				object oAreaObject = GetFirstObjectInArea(GetArea(GetFirstPC()), 1);
				int int6 = 0;
				int int7 = 0;
				while (GetIsObjectValid(oAreaObject)) {
				if (GetTag(oAreaObject) == "sith_ass_405") {
					(int6++);
				}
				else {
					if (GetTag(oAreaObject) == "sith_ass_406") {
						(int7++);
					}
				}
				oAreaObject = GetNextObjectInArea(GetArea(GetFirstPC()), 1);
				}
				if (int6 <= 1) {
				string string3 = ("sp_sith_rand" + IntToString((Random(3) + 1)));
					CreateObject(1, "sith_ass_405", GetLocation(GetObjectByTag(string3, 0)), 0);
				}
				if (int7 <= 1) {
				int nLocal = GetLocalNumber(GetArea(GetFirstPC()), 25);
				if ((nLocal > 0) && (nLocal < 20)) {
					string string5 = ("sp_sith2_rand" + IntToString((Random(2) + 1)));
					CreateObject(1, "sith_ass_406", GetLocation(GetObjectByTag(string5, 0)), 0);
					SetLocalNumber(GetArea(GetFirstPC()), 25, (nLocal - 1));
				}
				else {
					if (nLocal == 0) {
						if (int7 == 0) {
							DelayCommand(1.0, SignalEvent(OBJECT_SELF, EventUserDefined(4445)));
						}
					}
				}
				}
				float float1 = IntToFloat((Random(5) + 5));
				DelayCommand(float1, SignalEvent(OBJECT_SELF, EventUserDefined(4444)));
			}
			break;
		case 4445:
			SetLocalNumber(GetArea(GetFirstPC()), 25, 20);
			{
				object oCircleMandalorian = GetObjectByTag("npc_mandy_sarge", 0);
				AssignCommand(oCircleMandalorian, ClearAllActions());
				AssignCommand(oCircleMandalorian, ActionMoveToObject(GetObjectByTag("wp_sith_search1", 0), 1, 1.0));
				oCircleMandalorian = GetObjectByTag("npc_bralor", 0);
				AssignCommand(oCircleMandalorian, ClearAllActions());
				AssignCommand(oCircleMandalorian, ActionMoveToObject(GetObjectByTag("wp_sith_search2", 0), 1, 1.0));
				oCircleMandalorian = GetObjectByTag("npc_davrel", 0);
				AssignCommand(oCircleMandalorian, ClearAllActions());
				AssignCommand(oCircleMandalorian, ActionMoveToObject(GetObjectByTag("wp_sith_search3", 0), 1, 1.0));
				oCircleMandalorian = GetObjectByTag("npc_kelborn", 0);
				AssignCommand(oCircleMandalorian, ClearAllActions());
				AssignCommand(oCircleMandalorian, ActionMoveToObject(GetObjectByTag("wp_sith_search4", 0), 1, 1.0));
				oCircleMandalorian = GetObjectByTag("npc_tagren", 0);
				AssignCommand(oCircleMandalorian, ClearAllActions());
				AssignCommand(oCircleMandalorian, ActionMoveToObject(GetObjectByTag("wp_sith_search5", 0), 1, 1.0));
				oCircleMandalorian = GetObjectByTag("CircleMandalorian", 0);
				AssignCommand(oCircleMandalorian, ClearAllActions());
				AssignCommand(oCircleMandalorian, ActionMoveToObject(GetObjectByTag("wp_sith_search6", 0), 1, 1.0));
				oCircleMandalorian = GetObjectByTag("CircleMandalorian", 1);
				AssignCommand(oCircleMandalorian, ClearAllActions());
				AssignCommand(oCircleMandalorian, ActionMoveToObject(GetObjectByTag("wp_sith_search7", 0), 1, 1.0));
			}
			break;
	}
}
