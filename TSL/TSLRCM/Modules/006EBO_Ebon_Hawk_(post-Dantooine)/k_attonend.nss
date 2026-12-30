#include "k_inc_glob_party"

void main() {
	if (GetLocalBoolean(OBJECT_SELF, 30)) {
		return;
	}
	SetLocalBoolean(OBJECT_SELF, 30, 1);
	ClearPlayerParty();
	SpawnIndividualPartyMember(0, "WP_650END_ATTON_0");
	object oAtton = GetObjectByTag("Atton", 0);
	effect efDamage = EffectDamage((GetCurrentHitPoints(oAtton) - 1), 8, 0);
	ApplyEffectToObject(0, efDamage, oAtton, 0.0);
	if (GetGlobalBoolean("000_PLAYER_GENDER") == TRUE) {
		SpawnIndividualPartyMember(9, "WP_650END_0");
	}
	else {
		if (GetGlobalBoolean("000_PLAYER_GENDER") == FALSE) {
			SpawnIndividualPartyMember(11, "WP_650END_0");
		}
	}
	SetGlobalNumber("000_PSYCHOTIC", 0);
	AssignCommand(GetFirstPC(), ClearAllActions());
	AssignCommand(oAtton, ClearAllActions());
	AssignCommand(GetFirstPC(), ActionStartConversation(oAtton, "AttonEnd", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
}
