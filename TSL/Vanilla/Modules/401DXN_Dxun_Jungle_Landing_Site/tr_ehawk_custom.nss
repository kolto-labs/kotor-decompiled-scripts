#include "k_inc_glob_party"

void main() {
	object oEntering = GetEnteringObject();
	if ((oEntering == GetPartyLeader())) {
		int int1 = 4;
		int int2 = 4;
		SetGlobalNumber("003EBO_BACKGROUND", int1);
		SetGlobalNumber("003EBO_RETURN_DEST", int2);
		SetGlobalFadeOut(0.0, 1.0, 0.0, 0.0, 0.0);
		DelayCommand(1.0, ClearPlayerParty());
		DelayCommand(2.0, StartNewModule("003EBO", "WP_from_outside", "", "", "", "", "", ""));
	}
}
