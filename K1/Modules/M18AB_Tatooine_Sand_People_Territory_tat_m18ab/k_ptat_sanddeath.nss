#include "k_inc_generic"

void main() {
	object oNPC = GetPartyMemberByIndex(0);
	object oMember = GetPartyMemberByIndex(1);
	object oMember2 = GetPartyMemberByIndex(2);
	object oPC = GetFirstPC();
	object oEntering = GetEnteringObject();
	object oTat18_tuskanfac = GetObjectByTag("tat18_tuskanfac", 0);
	if ((IsObjectPartyMember(oEntering) && (GetGlobalBoolean("tat_TuskenDead") == FALSE)) && (GetIsEnemy(oPC, oTat18_tuskanfac) == TRUE)) {
		ApplyEffectToObject(0, EffectDeath(0, 1), oMember, 0.0);
		ApplyEffectToObject(0, EffectDeath(0, 1), oMember2, 0.0);
		ApplyEffectToObject(0, EffectDeath(0, 1), oNPC, 0.0);
	}
}
