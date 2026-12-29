#include "k_inc_generic"

void main() {
	object oTelosDoor3A2;
	if ((!GetLocalBoolean(GetObjectByTag("TermDA", 0), 30))) {
		oTelosDoor3A2 = GetObjectByTag("TelosDoor3A1", 0);
		AssignCommand(oTelosDoor3A2, ActionCloseDoor(oTelosDoor3A2));
		SetLocked(oTelosDoor3A2, 1);
		oTelosDoor3A2 = GetObjectByTag("TelosDoor3A2", 0);
		SetLocked(oTelosDoor3A2, 0);
		AssignCommand(oTelosDoor3A2, ActionOpenDoor(oTelosDoor3A2));
		SetLocalBoolean(GetObjectByTag("TermDA", 0), 30, 1);
		return;
	}
	else {
		if (GetLocalBoolean(GetObjectByTag("TermDA", 0), 30)) {
			oTelosDoor3A2 = GetObjectByTag("TelosDoor3A1", 0);
			SetLocked(oTelosDoor3A2, 0);
			AssignCommand(oTelosDoor3A2, ActionOpenDoor(oTelosDoor3A2));
			oTelosDoor3A2 = GetObjectByTag("TelosDoor3A2", 0);
			AssignCommand(oTelosDoor3A2, ActionCloseDoor(oTelosDoor3A2));
			SetLocked(oTelosDoor3A2, 1);
			SetLocalBoolean(GetObjectByTag("TermDA", 0), 30, 0);
		}
	}
}
