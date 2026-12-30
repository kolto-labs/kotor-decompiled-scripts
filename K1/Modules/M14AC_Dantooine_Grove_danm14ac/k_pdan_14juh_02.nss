#include "k_inc_dan_v1"

void main() {
	object oDan14_juhani = GetObjectByTag("dan14_juhani", 0);
	object oEntering = GetEnteringObject();
	if (IsObjectPartyMember(oEntering) && HasNeverTriggered()) {
		AwardStealthXP(GetFirstPC());
		ChangeToStandardFaction(oDan14_juhani, 1);
		AssignCommand(oDan14_juhani, ClearAllActions());
		AssignCommand(oDan14_juhani, GN_DetermineCombatRound());
	}
}
