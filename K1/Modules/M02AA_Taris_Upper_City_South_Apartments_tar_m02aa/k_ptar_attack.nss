#include "k_inc_utility"
#include "k_inc_generic_v1"

void main() {
	object oNPC = GetPartyMemberByIndex(0);
	object oPartyMember = GetPartyMemberByIndex(1);
	ChangeToStandardFaction(GetObjectByTag("Trooper1", 0), 1);
	DelayCommand(1.0, AssignCommand(GetObjectByTag("Trooper1", 0), GN_DetermineCombatRound(OBJECT_INVALID)));
	ChangeToStandardFaction(GetObjectByTag("Droid1", 0), 1);
	DelayCommand(1.0, AssignCommand(GetObjectByTag("Droid1", 0), GN_DetermineCombatRound(OBJECT_INVALID)));
	ChangeToStandardFaction(GetObjectByTag("Droid2", 0), 1);
	DelayCommand(1.0, AssignCommand(GetObjectByTag("Droid2", 0), ActionAttack(GetObjectByTag("carth", 0), 0)));
	ChangeToStandardFaction(GetObjectByTag("Duros", 0), 2);
	DelayCommand(0.5, AssignCommand(GetObjectByTag("Duros", 0), GN_DetermineCombatRound(OBJECT_INVALID)));
	AssignCommand(oNPC, SetFacingPoint(GetPosition(GetObjectByTag("Trooper1", 0))));
	SetLockOrientationInDialog(oPartyMember, 0);
}
