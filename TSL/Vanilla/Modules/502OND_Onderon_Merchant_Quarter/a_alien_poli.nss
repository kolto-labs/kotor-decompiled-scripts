#include "k_inc_utility"

void main() {
	int nParam1 = GetScriptParameter(1);
	object oAl_twilek;
	object oSw_exit3;
	switch (nParam1) {
		case 0:
			oAl_twilek = GetObjectByTag("al_gran", 0);
			AssignCommand(GetFirstPC(), ActionMoveToObject(oAl_twilek, 0, 2.0));
			break;
		case 1:
			oSw_exit3 = GetObjectByTag("sw_exit3", 0);
			oAl_twilek = GetObjectByTag("al_twilek", 0);
			DelayCommand(0.5, UT_ExitArea(0, 3, oAl_twilek));
			oAl_twilek = GetObjectByTag("al_gran", 0);
			DelayCommand(2.1, UT_ExitArea(0, 3, oAl_twilek));
			break;
	}
}
