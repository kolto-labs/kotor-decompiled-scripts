#include "k_inc_hawk"

// Prototypes
void sub2();
void sub1();

void sub2() {
	SetNPCSelectability(6, 0);
	AurPostString("Kreia is NOT selectable", 5, 19, 10.0);
	AurPostString("Showing party selection", 5, 20, 10.0);
	ShowPartySelectionGUI("check_party_gui", 0xFFFFFFFF, 0xFFFFFFFF, 0);
}

void sub1() {
	if ((GetGlobalBoolean("401_FIRST_ENTER") && (GetGlobalNumber("502OND_End_First") > 0))) {
		AurPostString("Atton is selectable", 5, 19, 10.0);
		SetNPCSelectability(0, 1);
	}
	else {
		SetNPCSelectability(0, 0);
		AurPostString("Atton is NOT selectable", 5, 19, 10.0);
	}
	AurPostString("Showing party selection", 5, 20, 10.0);
	ShowPartySelectionGUI("check_party_gui", 0xFFFFFFFF, 0xFFFFFFFF, 0);
}

void main() {
	SetNPCSelectability(6, 1);
	SetNPCSelectability(0, 1);
	object oEntering = GetEnteringObject();
	if ((oEntering == GetFirstPC())) {
		if ((GetGlobalNumber("003_IN_COMBAT") == 1)) {
			BarkString(OBJECT_INVALID, 135165, 0xFFFFFFFF, 0xFFFFFFFF);
			return;
		}
		else {
			if ((GetGlobalNumber("003EBO_RETURN_DEST") == 8)) {
				BarkString(OBJECT_INVALID, 129942, 0xFFFFFFFF, 0xFFFFFFFF);
				return;
			}
			else {
				if ((GetGlobalNumber("003EBO_RETURN_DEST") == 4)) {
					SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
					SetFadeUntilScript();
					AurPostString("Leaving the hawk", 15, 22, 10.0);
					DelayCommand(1.0, sub1());
				}
				else {
					if ((GetGlobalNumber("003EBO_RETURN_DEST") == 6)) {
						SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
						SetFadeUntilScript();
						AurPostString("Leaving the hawk", 15, 22, 10.0);
						DelayCommand(1.0, sub2());
					}
					else {
						SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
						SetFadeUntilScript();
						ShowPartySelectionGUI("check_party_gui", (-1), (-1), 1);
					}
				}
			}
		}
	}
}
