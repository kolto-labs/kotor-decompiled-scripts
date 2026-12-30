#include "k_inc_generic"

void main() {
	object oAirlock2a;
	if ((!GetLocalBoolean(GetObjectByTag("TermAirlock2", 0), 30))) {
		oAirlock2a = GetObjectByTag("Airlock2", 0);
		DelayCommand(1.0, AssignCommand(oAirlock2a, ActionCloseDoor(oAirlock2a)));
		DelayCommand(1.0, SetLocked(oAirlock2a, 1));
		oAirlock2a = GetObjectByTag("Airlock2a", 0);
		DelayCommand(1.0, SetLocked(oAirlock2a, 0));
		DelayCommand(1.0, AssignCommand(oAirlock2a, ActionOpenDoor(oAirlock2a)));
		SetLocalBoolean(GetObjectByTag("TermAirlock2", 0), 30, 1);
		return;
	}
	if (GetLocalBoolean(GetObjectByTag("TermAirlock2", 0), 30)) {
		oAirlock2a = GetObjectByTag("Airlock2", 0);
		DelayCommand(1.0, SetLocked(oAirlock2a, 0));
		DelayCommand(1.0, AssignCommand(oAirlock2a, ActionOpenDoor(oAirlock2a)));
		oAirlock2a = GetObjectByTag("Airlock2a", 0);
		DelayCommand(1.0, SetLocked(oAirlock2a, 1));
		DelayCommand(1.0, AssignCommand(oAirlock2a, ActionCloseDoor(oAirlock2a)));
		SetLocalBoolean(GetObjectByTag("TermAirlock2", 0), 30, 0);
	}
}
