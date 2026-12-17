#include "k_inc_debug"

void main() {
	object oPC = GetFirstPC();
	if ((GetEnteringObject() == oPC)) {
		object oK37_plc_cold1 = GetObjectByTag("k37_plc_cold1", 0);
		object oK37_plc_heat3 = GetObjectByTag("k37_plc_heat3", 0);
		if (GetIsObjectValid(oK37_plc_cold1)) {
			Db_PostString("Trap Valid", 10, 10, 10.0);
			AssignCommand(oK37_plc_cold1, ActionPlayAnimation(205, 1.0, 0.0));
		}
		if (GetIsObjectValid(oK37_plc_heat3)) {
			Db_PostString("Second Trap Valid", 8, 8, 10.0);
			AssignCommand(oK37_plc_heat3, ActionPlayAnimation(204, 1.0, 0.0));
		}
	}
}
