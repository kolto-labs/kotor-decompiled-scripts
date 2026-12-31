#include "k_inc_ai_old"

void main() {
	object oEntering = GetEnteringObject();
	if ((!GetIsPartyLeader(oEntering))) {
		return;
	}
	if (GetLocalBoolean(OBJECT_SELF, 40)) {
		return;
	}
	SetLocalBoolean(OBJECT_SELF, 40, 1);
	object oG_darkpc = GetObjectByTag("g_darkpc", 0);
	ChangeToStandardFaction(oG_darkpc, 1);
	DelayCommand(0.1, AssignCommand(oG_darkpc, ActionAttack(GetFirstPC(), 0)));
	DelayCommand(0.2, GN_OldDetermineCombatRound(OBJECT_INVALID));
}
