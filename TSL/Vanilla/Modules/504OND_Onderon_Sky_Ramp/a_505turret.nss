#include "k_inc_revive"

void main() {
	SetGlobalNumber("500OND_Turret", 1);
	if (GetIsXBox()) {
		StartNewModule("505OND", "", "", "", "", "", "", "");
	}
	else {
		RevivePartyMembers();
		SetSoloMode(0);
		SetPartyLeader(0xFFFFFFFF);
		DelayCommand(0.2, StartNewModule("505OND", "", "", "", "", "", "", ""));
	}
}
