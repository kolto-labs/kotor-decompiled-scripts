#include "k_inc_fab"

// Prototypes
void sub1(string stringParam1, int intParam2);

void sub1(string stringParam1, int intParam2) {
	FAB_Spawn(stringParam1, intParam2);
}

void main() {
	string sParam = GetScriptStringParameter();
	int nParam1 = GetScriptParameter(1);
	int nParam2 = GetScriptParameter(2);
	AurPostString((((("Spawning " + sParam) + " at sp_") + sParam) + IntToString(nParam1)), 5, 5, 5.0);
	DelayCommand(IntToFloat(nParam2), sub1(sParam, nParam1));
}
