#include "k_inc_glob_party"

// Prototypes
void sub1(int intParam1);

void sub1(int intParam1) {
	string string1 = GetNPCTag(intParam1);
	object oTarget = GetObjectByTag(string1, 0);
	if (GetIsObjectValid(oTarget)) {
		DestroyObject(oTarget, 0.0, 1, 0.0, 0);
	}
}

void main() {
	AurPostString("***clearing party", 5, 15, 10.0);
	int int1 = 0;
	while (int1 < 12) {
		sub1(int1);
		(int1++);
	}
	ShowPartySelectionGUI("", 0xFFFFFFFF, 0xFFFFFFFF, 0);
}
