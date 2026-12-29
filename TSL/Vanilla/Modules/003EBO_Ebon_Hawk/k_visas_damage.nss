#include "k_inc_glob_party"

#include "k_inc_switch"

// Prototypes
void sub1();

void sub1() {
	SpawnIndividualPartyMember(0, "WP_gspawn_atton");
	if (GetNPCSelectability(4)) {
		SpawnIndividualPartyMember(4, "WP_gspawn_handmaiden");
	}
	else {
		if (GetNPCSelectability(11)) {
			SpawnIndividualPartyMember(11, "WP_gspawn_disciple");
		}
	}
}

void main() {
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_HENCH_EVENT_ON_DAMAGE);
	if (GetLocalBoolean(OBJECT_SELF, 31)) {
		return;
	}
	float float1 = IntToFloat(GetCurrentHitPoints(OBJECT_SELF));
	float float3 = IntToFloat(GetMaxHitPoints(OBJECT_SELF));
	float float5 = (float1 / float3);
	if (float5 <= 0.5) {
		SetLocalBoolean(OBJECT_SELF, 31, 1);
		AurPostString("k_visas_damage: Visas below 50% life, start conversation", 10, 10, 5.0);
		object oVisasCut = GetObjectByTag("VisasCut", 0);
		NoClicksFor(2.0);
		object oPC = GetFirstPC();
		CancelCombat(OBJECT_SELF);
		CancelCombat(oPC);
		AssignCommand(OBJECT_SELF, SurrenderToEnemies());
		AssignCommand(OBJECT_SELF, ClearAllActions());
		AssignCommand(OBJECT_SELF, ClearAllEffects());
		AssignCommand(oPC, ClearAllActions());
		AssignCommand(oPC, ClearAllEffects());
		ChangeToStandardFaction(oVisasCut, 2);
		AssignCommand(oVisasCut, SurrenderToEnemies());
		AssignCommand(oVisasCut, ClearAllEffects());
		AssignCommand(oVisasCut, ClearAllActions());
		SetLocalBoolean(oVisasCut, 30, 1);
		sub1();
		SetGlobalNumber("003_IN_COMBAT", 0);
		SetGlobalFadeOut(0.0, 1.0, 0.0, 0.0, 0.0);
		SetFadeUntilScript();
		DelayCommand(1.0, AssignCommand(oVisasCut, ActionStartConversation(GetFirstPC(), "visasmarr", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
	}
}
