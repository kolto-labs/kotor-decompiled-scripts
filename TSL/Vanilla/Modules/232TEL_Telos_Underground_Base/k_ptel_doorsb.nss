#include "k_inc_generic"

void main() {
	object oTelosDoor3B2;
	object oTermDB = GetObjectByTag("TermDB", 0);
	if ((!GetLocalBoolean(oTermDB, 30))) {
		oTelosDoor3B2 = GetObjectByTag("TelosDoor3B1", 0);
		AssignCommand(oTelosDoor3B2, ActionCloseDoor(oTelosDoor3B2));
		SetLocked(oTelosDoor3B2, 1);
		oTelosDoor3B2 = GetObjectByTag("TelosDoor3B2", 0);
		SetLocked(oTelosDoor3B2, 0);
		AssignCommand(oTelosDoor3B2, ActionOpenDoor(oTelosDoor3B2));
		SetLocalBoolean(oTermDB, 30, 1);
		return;
	}
	else {
		if (GetLocalBoolean(oTermDB, 30)) {
			oTelosDoor3B2 = GetObjectByTag("TelosDoor3B1", 0);
			SetLocked(oTelosDoor3B2, 0);
			AssignCommand(oTelosDoor3B2, ActionOpenDoor(oTelosDoor3B2));
			oTelosDoor3B2 = GetObjectByTag("TelosDoor3B2", 0);
			AssignCommand(oTelosDoor3B2, ActionCloseDoor(oTelosDoor3B2));
			SetLocked(oTelosDoor3B2, 1);
			SetLocalBoolean(oTermDB, 30, 0);
		}
	}
}
