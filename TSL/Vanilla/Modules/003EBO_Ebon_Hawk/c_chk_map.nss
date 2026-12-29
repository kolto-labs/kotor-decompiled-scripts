#include "k_inc_utility"

int StartingConditional() {
	int nParam1 = GetScriptParameter(1);
	string sParam = GetScriptStringParameter();
	int int3 = 0;
	switch (nParam1) {
		case 0:
			if ((GetGlobalNumber("900MAL_Open") != 1)) {
				int3 = 1;
			}
			break;
		case 1:
			if ((GetGlobalNumber("262TEL_Escape_Telos") == 1)) {
				int3 = 1;
			}
			break;
		case 2:
			if (((GetGlobalNumber("262TEL_Escape_Telos") == 1) && (GetGlobalNumber("401DXN_Visisted") != 1))) {
				int3 = 1;
			}
			break;
		case 3:
			if (((GetGlobalNumber("262TEL_Escape_Telos") == 1) && (GetGlobalNumber("401DXN_Visisted") == 1))) {
				int3 = 1;
			}
			break;
		case 4:
			if ((GetGlobalNumber("262TEL_Escape_Telos") == 1)) {
				int3 = 1;
			}
			break;
		case 5:
			if (((GetGlobalNumber("262TEL_Escape_Telos") == 1) && (GetGlobalNumber("401DXN_Visisted") == 1))) {
				int3 = 1;
			}
			break;
		case 6:
			if ((GetGlobalNumber("262TEL_Escape_Telos") == 1)) {
				int3 = 1;
			}
			break;
		case 7:
			return 0;
			break;
		case 8:
			if ((GetGlobalNumber("900MAL_Open") == 1)) {
				int3 = 1;
			}
			break;
	}
	return int3;
}
