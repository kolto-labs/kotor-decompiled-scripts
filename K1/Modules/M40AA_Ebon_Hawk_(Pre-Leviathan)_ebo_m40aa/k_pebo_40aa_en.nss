#include "k_inc_utility"

void main() {
	location location1;
	object oPebn_zaalbar;
	object oZaalbar;
	int int1 = 0;
	UT_ClearAllPartyMembers();
	SetGlobalBoolean("K_AT_EBON_HAWK", 1);
	if ((IsAvailableCreature(0) || (int1 == 1))) {
		oZaalbar = GetObjectByTag("bastila", 0);
		oPebn_zaalbar = GetWaypointByTag("pebn_bastila");
		location1 = GetLocation(oPebn_zaalbar);
		if ((GetIsObjectValid(oPebn_zaalbar) && (!GetIsObjectValid(oZaalbar)))) {
			DelayCommand(0.5, UT_SpawnAvailableNPC(0, location1));
		}
	}
	if ((IsAvailableCreature(2) || (int1 == 1))) {
		oZaalbar = GetObjectByTag("carth", 0);
		oPebn_zaalbar = GetWaypointByTag("pebn_carth");
		location1 = GetLocation(oPebn_zaalbar);
		if ((GetIsObjectValid(oPebn_zaalbar) && (!GetIsObjectValid(oZaalbar)))) {
			DelayCommand(0.5, UT_SpawnAvailableNPC(2, location1));
		}
	}
	if ((IsAvailableCreature(1) || (int1 == 1))) {
		oZaalbar = GetObjectByTag("cand", 0);
		oPebn_zaalbar = GetWaypointByTag("pebn_canderous");
		location1 = GetLocation(oPebn_zaalbar);
		if ((GetIsObjectValid(oPebn_zaalbar) && (!GetIsObjectValid(oZaalbar)))) {
			DelayCommand(0.5, UT_SpawnAvailableNPC(1, location1));
		}
	}
	if ((IsAvailableCreature(3) || (int1 == 1))) {
		oZaalbar = GetObjectByTag("hk47", 0);
		oPebn_zaalbar = GetWaypointByTag("pebn_hk47");
		location1 = GetLocation(oPebn_zaalbar);
		if ((GetIsObjectValid(oPebn_zaalbar) && (!GetIsObjectValid(oZaalbar)))) {
			DelayCommand(0.5, UT_SpawnAvailableNPC(3, location1));
		}
	}
	if ((IsAvailableCreature(4) || (int1 == 1))) {
		oZaalbar = GetObjectByTag("jolee", 0);
		oPebn_zaalbar = GetWaypointByTag("pebn_jolee");
		location1 = GetLocation(oPebn_zaalbar);
		if ((GetIsObjectValid(oPebn_zaalbar) && (!GetIsObjectValid(oZaalbar)))) {
			DelayCommand(0.5, UT_SpawnAvailableNPC(4, location1));
		}
	}
	if ((IsAvailableCreature(5) || (int1 == 1))) {
		oZaalbar = GetObjectByTag("juhani", 0);
		oPebn_zaalbar = GetWaypointByTag("pebn_juhani");
		location1 = GetLocation(oPebn_zaalbar);
		if ((GetIsObjectValid(oPebn_zaalbar) && (!GetIsObjectValid(oZaalbar)))) {
			DelayCommand(0.5, UT_SpawnAvailableNPC(5, location1));
		}
	}
	if ((IsAvailableCreature(6) || (int1 == 1))) {
		oZaalbar = GetObjectByTag("mission", 0);
		oPebn_zaalbar = GetWaypointByTag("pebn_mission");
		location1 = GetLocation(oPebn_zaalbar);
		if ((GetIsObjectValid(oPebn_zaalbar) && (!GetIsObjectValid(oZaalbar)))) {
			DelayCommand(0.5, UT_SpawnAvailableNPC(6, location1));
		}
	}
	if ((IsAvailableCreature(7) || (int1 == 1))) {
		oZaalbar = GetObjectByTag("t3m4", 0);
		oPebn_zaalbar = GetWaypointByTag("pebn_t3m4");
		location1 = GetLocation(oPebn_zaalbar);
		if ((GetIsObjectValid(oPebn_zaalbar) && (!GetIsObjectValid(oZaalbar)))) {
			DelayCommand(0.5, UT_SpawnAvailableNPC(7, location1));
		}
	}
	if ((IsAvailableCreature(8) || (int1 == 1))) {
		oZaalbar = GetObjectByTag("zaalbar", 0);
		oPebn_zaalbar = GetWaypointByTag("pebn_zaalbar");
		location1 = GetLocation(oPebn_zaalbar);
		if ((GetIsObjectValid(oPebn_zaalbar) && (!GetIsObjectValid(oZaalbar)))) {
			DelayCommand(0.5, UT_SpawnAvailableNPC(8, location1));
		}
	}
}
