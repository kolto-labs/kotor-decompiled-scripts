#include "k_inc_generic"

void main() {
	object oTelosDoor3C2;
	object oTermDC = GetObjectByTag("TermDC", 0);
	if ((!GetLocalBoolean(oTermDC, 30))) {
		oTelosDoor3C2 = GetObjectByTag("TelosDoor3C1", 0);
		AssignCommand(oTelosDoor3C2, ActionCloseDoor(oTelosDoor3C2));
		SetLocked(oTelosDoor3C2, 1);
		oTelosDoor3C2 = GetObjectByTag("TelosDoor3C2", 0);
		SetLocked(oTelosDoor3C2, 0);
		AssignCommand(oTelosDoor3C2, ActionOpenDoor(oTelosDoor3C2));
		SetLocalBoolean(oTermDC, 30, 1);
		return;
	}
	else {
		if (GetLocalBoolean(oTermDC, 30)) {
			oTelosDoor3C2 = GetObjectByTag("TelosDoor3C1", 0);
			SetLocked(oTelosDoor3C2, 0);
			AssignCommand(oTelosDoor3C2, ActionOpenDoor(oTelosDoor3C2));
			oTelosDoor3C2 = GetObjectByTag("TelosDoor3C2", 0);
			AssignCommand(oTelosDoor3C2, ActionCloseDoor(oTelosDoor3C2));
			SetLocked(oTelosDoor3C2, 1);
			SetLocalBoolean(oTermDC, 30, 0);
		}
	}
}
