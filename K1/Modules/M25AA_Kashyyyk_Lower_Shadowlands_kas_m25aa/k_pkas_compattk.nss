#include "k_inc_kas"

void main() {
	object oKas25_defense1 = GetWaypointByTag("kas25_defense1");
	object oKas25_defense2 = GetWaypointByTag("kas25_defense2");
	location lLocation = GetLocation(oKas25_defense1);
	location location3 = GetLocation(oKas25_defense2);
	SetComputerAttackLocal(1);
	CreateObject(1, "kas25_drdmkfour1", lLocation, 0);
	CreateObject(1, "kas25_drdmkfour2", location3, 0);
}
