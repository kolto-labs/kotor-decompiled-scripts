#include "k_inc_generic"

void main() {
	object oAirlock1a;
	if ((!GetLocalBoolean(GetObjectByTag("TermAirlock1", 0), 30))) {
		oAirlock1a = GetObjectByTag("Airlock1", 0);
		DelayCommand(1.0, AssignCommand(oAirlock1a, ActionCloseDoor(oAirlock1a)));
		DelayCommand(1.0, SetLocked(oAirlock1a, 1));
		oAirlock1a = GetObjectByTag("Airlock1a", 0);
		DelayCommand(1.0, SetLocked(oAirlock1a, 0));
		DelayCommand(1.0, AssignCommand(oAirlock1a, ActionOpenDoor(oAirlock1a)));
		SetLocalBoolean(GetObjectByTag("TermAirlock1", 0), 30, 1);
		return;
	}
	if (GetLocalBoolean(GetObjectByTag("TermAirlock1", 0), 30)) {
		oAirlock1a = GetObjectByTag("Airlock1", 0);
		DelayCommand(1.0, SetLocked(oAirlock1a, 0));
		DelayCommand(1.0, AssignCommand(oAirlock1a, ActionOpenDoor(oAirlock1a)));
		oAirlock1a = GetObjectByTag("Airlock1a", 0);
		DelayCommand(1.0, SetLocked(oAirlock1a, 1));
		DelayCommand(1.0, AssignCommand(oAirlock1a, ActionCloseDoor(oAirlock1a)));
		SetLocalBoolean(GetObjectByTag("TermAirlock1", 0), 30, 0);
	}
}
