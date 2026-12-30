#include "k_inc_generic"

// Prototypes
void sub1();

void sub1() {
	object oSithassassin = CreateObject(1, "sithassassin", GetLocation(GetObjectByTag("wp_assassin1_end", 0)), 0);
}

void main() {
	object oPC = GetEnteringObject();
	if (((GetFirstPC() == oPC) || (GetNextPC() == oPC)) || (GetNextPC() == oPC)) {
		AurPostString("GetIsPC == True", 5, 5, 1.0);
		object oDarthSion = GetObjectByTag("DarthSion", 0);
		if (!GetIsObjectValid(oDarthSion)) {
			return;
		}
		if (GetLocalBoolean(GetObjectByTag("tr_enter", 0), 41)) {
			SetLocalBoolean(GetObjectByTag("tr_enter", 0), 41, 0);
			SetGlobalFadeOut(0.0, 0.1, 0.0, 0.0, 0.0);
			AurPostString(("tr_enter: Starting Sion flee 702KOR_Sion=" + IntToString(GetGlobalNumber("702KOR_Sion"))), 5, 5, 2.0);
			DestroyObject(GetObjectByTag("SithAssassin1", 1), 0.0, 0, 0.0, 0);
			DestroyObject(GetObjectByTag("SithAssassin", 0), 0.0, 0, 0.0, 0);
			SetCommandable(1, oDarthSion);
			ChangeToStandardFaction(oDarthSion, 5);
			AssignCommand(oDarthSion, SurrenderToEnemies());
			AssignCommand(oDarthSion, ClearAllActions());
			AssignCommand(oDarthSion, ActionJumpToObject(GetObjectByTag("wp_sion_end", 0), 1));
			sub1();
			effect efHeal = EffectHeal(10);
			oPC = GetFirstPC();
			if (GetCurrentHitPoints(oPC) == 0) {
				ApplyEffectToObject(0, efHeal, oPC, 0.0);
			}
			DelayCommand(0.1, AssignCommand(oPC, ClearAllActions()));
			DelayCommand(0.1, AssignCommand(oPC, ActionJumpToObject(GetObjectByTag("sp_pc_end1", 0), 1)));
			object object15 = GetNextPC();
			object oSp_pc_end2 = GetObjectByTag("sp_pc_end2", 0);
			if (GetIsObjectValid(object15)) {
				if (GetCurrentHitPoints(object15) == 0) {
					ApplyEffectToObject(0, efHeal, object15, 0.0);
				}
				DelayCommand(0.1, AssignCommand(object15, ClearAllActions()));
				DelayCommand(0.1, AssignCommand(object15, ActionJumpToObject(oSp_pc_end2, 1)));
			}
			object15 = GetNextPC();
			if (GetIsObjectValid(object15)) {
				if (GetCurrentHitPoints(object15) == 0) {
					ApplyEffectToObject(0, efHeal, object15, 0.0);
				}
				DelayCommand(0.1, AssignCommand(object15, ClearAllActions()));
				DelayCommand(0.1, AssignCommand(object15, ActionJumpToObject(oSp_pc_end2, 1)));
			}
			AurPostString("tr_exit: Time to chitchat Sion", 5, 5, 5.0);
			AssignCommand(oDarthSion, ActionStartConversation(oPC, "sion", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
		}
	}
}
