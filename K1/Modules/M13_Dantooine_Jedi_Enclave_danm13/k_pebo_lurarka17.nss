#include "k_inc_utility"

void main() {
	UT_LightMed(GetFirstPC());
	UT_ExitArea(0);
	object oSasha = GetObjectByTag("sasha", 0);
	DelayCommand(1.0, AssignCommand(oSasha, UT_ExitArea(0)));
}
