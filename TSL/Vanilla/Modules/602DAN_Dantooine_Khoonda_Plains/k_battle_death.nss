#include "k_inc_switch"

void main() {
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
	int int1 = 0;
	object oArea = GetArea(GetFirstPC());
	object oAreaObject = GetFirstObjectInArea(oArea, 1);
	while (GetIsObjectValid(oAreaObject)) {
		if ((GetStandardFaction(oAreaObject) == 1)) {
			(int1++);
		}
		oAreaObject = GetNextObjectInArea(oArea, 1);
	}
	AurPostString(("mercs remaining: " + IntToString(int1)), 5, 5, 5.0);
	if ((int1 == 0)) {
		SetGlobalNumber("602DAN_End", 1);
		SetGlobalNumber("601DAN_Battle_Mili", 4);
		object oPC = GetFirstPC();
		SetGlobalFadeOut(0.0, 2.0, 0.0, 0.0, 0.0);
		SetFadeUntilScript();
		SetGlobalFadeIn(3.0, 1.0, 0.0, 0.0, 0.0);
		DelayCommand(2.0, AssignCommand(oPC, ClearAllActions()));
		DelayCommand(2.0, AssignCommand(oPC, ActionJumpToObject(GetObjectByTag("wp_kh_pc1", 0), 1)));
		DelayCommand(2.0, AssignCommand(GetObjectByTag("npc_vrook", 0), ActionJumpToObject(GetObjectByTag("wp_vrook", 0), 1)));
		DelayCommand(2.1, AssignCommand(GetObjectByTag("npc_terena", 0), ActionStartConversation(oPC, "", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
	}
}
