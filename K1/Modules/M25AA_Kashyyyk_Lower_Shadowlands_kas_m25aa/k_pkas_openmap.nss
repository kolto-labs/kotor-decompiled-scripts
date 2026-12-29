#include "k_inc_utility"
#include "k_inc_generic"
#include "k_inc_kas"

void sub5();
void sub2();

void sub5() {
	int nGlobal = GetGlobalNumber("K_STAR_MAP");
	int nGlobal2 = GetGlobalNumber("K_SWG_BASTILA");
	int nLocalBool = GetLocalBoolean(OBJECT_SELF, SW_PLOT_HAS_TALKED_TO);
	if (nLocalBool == 0) {
		AurPostString(("K_STAR_MAP Before = " + IntToString(nGlobal)), 5, 5, 5.0);
		nGlobal = (nGlobal + 10);
		SetGlobalNumber("K_STAR_MAP", nGlobal);
		AurPostString(("K_STAR_MAP After = " + IntToString(nGlobal)), 5, 7, 5.0);
		if (nGlobal == 30) {
			if (nGlobal2 < 3) {
				SetGlobalNumber("K_SWG_BASTILA", 99);
			}
		}
		else {
			if (nGlobal == 40) {
				SetGlobalNumber("K_CAPTURED_LEV", 5);
				if (nGlobal2 < 5) {
					SetGlobalNumber("K_SWG_BASTILA", 99);
				}
			}
			else {
				if (nGlobal == 50) {
					SetGlobalNumber("K_KOTOR_MASTER", 30);
				}
			}
		}
		SetLocalBoolean(OBJECT_SELF, SW_PLOT_HAS_TALKED_TO, 1);
		UT_SetStarmapJournal();
		AurPostString(("Manaan Starmap = " + IntToString(GetGlobalBoolean("K_STAR_MAP_MANAAN"))), 5, 9, 4.0);
		AurPostString(("Kashyyyk Starmap = " + IntToString(GetGlobalBoolean("K_STAR_MAP_KASHYYYK"))), 5, 11, 4.0);
		AurPostString(("Korriban Starmap = " + IntToString(GetGlobalBoolean("K_STAR_MAP_KORRIBAN"))), 5, 13, 4.0);
		AurPostString(("Tatooine Starmap = " + IntToString(GetGlobalBoolean("K_STAR_MAP_TATOOINE"))), 5, 15, 4.0);
	}
}

void sub2() {
	UT_StarMap2PlayAnimation();
	sub5();
}

void main() {
	object oKas25_starmap = GetObjectByTag("kas25_starmap", 0);
	SetGlobalBoolean("kas_ComputerDown", 1);
	SetStarMapRecievedGlobal(1);
	CreateItemOnObject("kas_starpad", GetFirstPC(), 1);
	AssignCommand(oKas25_starmap, PlaySound("pl_starmap_open"));
	AssignCommand(oKas25_starmap, sub2());
	ActionPauseConversation();
	DelayCommand(14.0, ActionResumeConversation());
}
