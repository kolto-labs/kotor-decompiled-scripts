#include "k_inc_utility"
#include "k_inc_generic"

void main() {
	object oKas25_drdmkfour1 = GetObjectByTag("kas25_drdmkfour1", 0);
	object oKas25_drdmkfour2 = GetObjectByTag("kas25_drdmkfour2", 0);
	object oKas25_defense3 = GetWaypointByTag("kas25_defense3");
	object oKas25_defense4 = GetWaypointByTag("kas25_defense4");
	AssignCommand(oKas25_drdmkfour1, ActionMoveToObject(oKas25_defense3, 1, 1.0));
	AssignCommand(oKas25_drdmkfour2, ActionMoveToObject(oKas25_defense4, 1, 1.0));
}
