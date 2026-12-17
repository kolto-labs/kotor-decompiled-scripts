#include "k_inc_switch"

void main() {
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DAMAGE);
	float float1 = IntToFloat(GetCurrentHitPoints(OBJECT_SELF));
	float float3 = IntToFloat(GetMaxHitPoints(OBJECT_SELF));
	float float5 = (float1 / float3);
	if ((float5 <= 0.1)) {
		SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
		object oSamhan = GetObjectByTag("Samhan", 0);
		CancelCombat(oSamhan);
		AssignCommand(oSamhan, ClearAllActions());
		AssignCommand(oSamhan, ClearAllEffects());
		AssignCommand(oSamhan, SurrenderToEnemies());
		ChangeToStandardFaction(oSamhan, 5);
		SetLocalBoolean(oSamhan, 37, 1);
		object oPC = GetFirstPC();
		CancelCombat(oPC);
		AssignCommand(oPC, ClearAllActions());
		AssignCommand(oPC, ClearAllEffects());
		SetGlobalFadeIn(1.0, 1.0, 0.0, 0.0, 0.0);
		DelayCommand(1.0, AssignCommand(oSamhan, ActionStartConversation(oPC, "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
	}
}
