#include "k_inc_generic"

void main() {
	object oAirlock3a;
	if ((!GetLocalBoolean(GetObjectByTag("TermAirlock3", 0), 30))) {
		oAirlock3a = GetObjectByTag("Airlock3", 0);
		DelayCommand(1.0, AssignCommand(oAirlock3a, ActionCloseDoor(oAirlock3a)));
		DelayCommand(1.0, SetLocked(oAirlock3a, 1));
		oAirlock3a = GetObjectByTag("Airlock3a", 0);
		DelayCommand(1.0, SetLocked(oAirlock3a, 0));
		DelayCommand(1.0, AssignCommand(oAirlock3a, ActionOpenDoor(oAirlock3a)));
		SetLocalBoolean(GetObjectByTag("TermAirlock3", 0), 30, 1);
		return;
	}
	if (GetLocalBoolean(GetObjectByTag("TermAirlock3", 0), 30)) {
		oAirlock3a = GetObjectByTag("Airlock3", 0);
		DelayCommand(1.0, SetLocked(oAirlock3a, 0));
		DelayCommand(1.0, AssignCommand(oAirlock3a, ActionOpenDoor(oAirlock3a)));
		oAirlock3a = GetObjectByTag("Airlock3a", 0);
		DelayCommand(1.0, SetLocked(oAirlock3a, 1));
		DelayCommand(1.0, AssignCommand(oAirlock3a, ActionCloseDoor(oAirlock3a)));
		SetLocalBoolean(GetObjectByTag("TermAirlock3", 0), 30, 0);
	}
}
