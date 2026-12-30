#include "k_inc_utility"
#include "k_inc_generic_v1"

void main() {
	object oKas24_gorguard_1 = GetWaypointByTag("kas24_gorguard_1");
	object oKas24_gorguard_2 = GetWaypointByTag("kas24_gorguard_2");
	location lLoc = GetLocation(oKas24_gorguard_1);
	location lLoc2 = GetLocation(oKas24_gorguard_2);
	object oKas24_gorguar_01 = CreateObject(1, "kas24_gorguar_01", lLoc, 0);
	object object7 = CreateObject(1, "kas24_gorguar_01", lLoc2, 0);
	ChangeToStandardFaction(OBJECT_SELF, 20);
	AssignCommand(oKas24_gorguar_01, DelayCommand(1.0, GN_DetermineCombatRound(OBJECT_INVALID)));
	AssignCommand(object7, DelayCommand(1.0, GN_DetermineCombatRound(OBJECT_INVALID)));
	DelayCommand(1.0, GN_DetermineCombatRound(OBJECT_INVALID));
}
