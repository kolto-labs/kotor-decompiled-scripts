#include "k_inc_glob_party"

// Prototypes
void sub3();
void sub1(int intParam1);

void sub3() {
	RemoveNPCFromPartyToBase(0);
}

void sub1(int intParam1) {
	string string1 = GetNPCTag(intParam1);
	object oTarget = GetObjectByTag(string1, 0);
	if (GetIsObjectValid(oTarget) && (intParam1 != 0)) {
		if (IsObjectPartyMember(oTarget)) {
			RemoveNPCFromPartyToBase(intParam1);
		}
		else {
			DestroyObject(oTarget, 0.0, 1, 0.0, 0);
		}
	}
}

void main() {
	AurPostString("CLEARING PARTY FROM MAP!", 5, 20, 10.0);
	SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
	SetFadeUntilScript();
	int int1 = 0;
	while (int1 < 12) {
		sub1(int1);
		(int1++);
	}
	SetAreaUnescapable(1);
	DelayCommand(0.5, sub3());
	SetGlobalFadeIn(0.5, 1.0, 0.0, 0.0, 0.0);
}
