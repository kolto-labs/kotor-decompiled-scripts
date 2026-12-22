#include "k_inc_ai_old"
#include "k_inc_utility"

void sub5(object objectParam1, float floatParam2) {
	ClearAllActions();
	ActionWait(floatParam2);
	ActionJumpToObject(objectParam1, 0);
	ActionDoCommand(SetCommandable(1, OBJECT_SELF));
}

void sub3() {
	GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 1);
	ClearAllActions();
}

object sub2(int intParam1) {
	int nGlobal = GetGlobalNumber("403DXN_Battle_Circle");
	object oNpc_bralor;
	switch (nGlobal) {
		case 0:
			oNpc_bralor = GetObjectByTag("npc_davrel", 0);
			if ((intParam1 != 0)) {
				ApplyEffectToObject(1, EffectModifyAttacks(1), oNpc_bralor, 60.0);
			}
			break;
		case 1:
			oNpc_bralor = GetObjectByTag("npc_kex", 0);
			break;
		case 2:
			oNpc_bralor = GetObjectByTag("npc_tagren", 0);
			if ((intParam1 != 0)) {
				ApplyEffectToObject(1, EffectModifyAttacks(1), oNpc_bralor, 60.0);
			}
			break;
		case 3:
			oNpc_bralor = GetObjectByTag("npc_kelborn", 0);
			if ((intParam1 != 0)) {
				ApplyEffectToObject(1, EffectModifyAttacks(1), oNpc_bralor, 60.0);
			}
			break;
		case 4:
			oNpc_bralor = GetObjectByTag("npc_bralor", 0);
			if ((intParam1 != 0)) {
				ApplyEffectToObject(1, EffectModifyAttacks(2), oNpc_bralor, 60.0);
			}
			break;
	}
	return oNpc_bralor;
}

void sub1() {
	object oCircleMandalorian;
	object object2;
	oCircleMandalorian = GetObjectByTag("CircleMandalorian", 0);
	object2 = GetObjectByTag("CircleMandalorian", 1);
	AssignCommand(oCircleMandalorian, ClearAllActions());
	AssignCommand(object2, ClearAllActions());
	AssignCommand(oCircleMandalorian, SurrenderToEnemies());
	AssignCommand(object2, SurrenderToEnemies());
	ChangeToStandardFaction(oCircleMandalorian, 5);
	ChangeToStandardFaction(object2, 5);
	AssignCommand(oCircleMandalorian, ActionJumpToObject(GetObjectByTag("wp_circle_fighter1a", 0), 1));
	AssignCommand(object2, ActionJumpToObject(GetObjectByTag("wp_circle_fighter2a", 0), 1));
	SetLocalBoolean(oCircleMandalorian, 55, 1);
}

void main() {
	object oPC = GetFirstPC();
	object object3;
	object object4;
	int nGlobal = GetGlobalNumber("403DXN_Battle_Circle");
	int nParam1 = GetScriptParameter(1);
	int int5;
	int int6;
	sub1();
	switch (nParam1) {
		case 0:
			SetAreaUnescapable(1);
			object3 = sub2(0);
			SetGlobalLocation("403DXN_Duel_Start", GetLocation(object3));
			SetGlobalNumber("403DXN_Battle_CNPCs", GetPartyMemberCount());
			int5 = 0;
			{
				object object6 = GetFirstPC();
				while ((GetPartyMemberCount() > 1)) {
				int6 = 0;
				while ((int6 <= 12)) {
					if (IsNPCPartyMember(int6)) {
						object4 = GetNextPC();
						AurPostString(("NPC: " + GetTag(object4)), 5, (5 + int5), 5.0);
						SetGlobalNumber(("403DXN_Battle_CNPC" + IntToString(int5)), int6);
						RemovePartyMember(int6);
						AssignCommand(object4, sub3());
						ChangeToStandardFaction(object4, 5);
						AssignCommand(object4, ClearAllActions());
						AssignCommand(object4, ActionJumpToObject(GetWaypointByTag(("wp_circle_cnpc" + IntToString((int5 + 1)))), 1));
						AssignCommand(object4, ActionDoCommand(SetCommandable(0, object4)));
						(int5++);
					}
					(int6++);
				}
				}
				SetLocalBoolean(OBJECT_SELF, 50, 1);
				SetLocalBoolean(object3, 45, 0);
				AssignCommand(object6, ActionJumpToObject(GetObjectByTag("wp_circle_pc", 0), 1));
				AssignCommand(object3, sub5(GetObjectByTag("wp_circle_enemy", 0), 0.0));
				SetMinOneHP(object6, 1);
				ApplyEffectToObject(0, EffectHeal((GetMaxHitPoints(GetFirstPC()) - GetCurrentHitPoints(GetFirstPC()))), GetFirstPC(), 0.0);
				ApplyEffectToObject(0, EffectHeal((GetMaxHitPoints(object3) - GetCurrentHitPoints(object3))), object3, 0.0);
			}
			break;
		case 1:
			object3 = sub2(1);
			DelayCommand(0.5, AssignCommand(object3, ActionAttack(oPC, 0)));
			DelayCommand(0.5, ChangeToStandardFaction(object3, 1));
			DelayCommand(0.6, GN_OldDetermineCombatRound(OBJECT_INVALID));
			SetLocalBoolean(GetObjectByTag("npc_mandy_sarge", 0), 51, 0);
			break;
	}
}
