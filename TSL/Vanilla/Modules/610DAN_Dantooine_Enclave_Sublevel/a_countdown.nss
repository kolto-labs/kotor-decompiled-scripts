#include "k_inc_utility"

// Prototypes
void sub1(int intParam1, int intParam2);

void sub1(int intParam1, int intParam2) {
	SetLocalNumber(OBJECT_SELF, 20, (intParam1 - 1));
	SetCustomToken(intParam2, IntToString((intParam1 - 1)));
}

void main() {
	int nParam1 = GetScriptParameter(1);
	int nParam2 = GetScriptParameter(2);
	SetLocalNumber(OBJECT_SELF, 20, nParam1);
	while ((GetLocalNumber(OBJECT_SELF, 20) > 0)) {
		DelayCommand(1.0, sub1(GetLocalNumber(OBJECT_SELF, 20), nParam2));
	}
}
