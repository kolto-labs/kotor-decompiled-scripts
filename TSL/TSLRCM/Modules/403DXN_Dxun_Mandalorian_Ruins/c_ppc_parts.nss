#include "k_inc_generic"

// Prototypes
int sub1();

int sub1() {
	int int1;
	if (GetIsObjectValid(GetItemPossessedBy(GetFirstPC(), "PhasePulseConverterAssembly"))) {
		int1 = (int1 + 1);
	}
	if (GetIsObjectValid(GetItemPossessedBy(GetFirstPC(), "PhasePulseConverterCore"))) {
		int1 = (int1 + 1);
	}
	if (GetIsObjectValid(GetItemPossessedBy(GetFirstPC(), "PhasePulseConverterPS"))) {
		int1 = (int1 + 1);
	}
	return int1;
}

int StartingConditional() {
	int nParam1 = GetScriptParameter(1);
	if (sub1() == nParam1) {
		return 1;
	}
	return 0;
}
