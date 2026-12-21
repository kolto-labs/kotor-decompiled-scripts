#include "k_inc_utility"
#include "k_inc_generic_v1"

void main() {
	object oKas25_wraid = GetObjectByTag("kas25_wraid", 0);
	object oKas25_wp_wraid3 = GetWaypointByTag("kas25_wp_wraid3");
	AssignCommand(oKas25_wraid, ActionMoveToObject(oKas25_wp_wraid3, 1, 1.0));
	AssignCommand(oKas25_wraid, ActionDoCommand(GN_DetermineCombatRound(OBJECT_INVALID)));
	ChangeToStandardFaction(oKas25_wraid, 1);
}
