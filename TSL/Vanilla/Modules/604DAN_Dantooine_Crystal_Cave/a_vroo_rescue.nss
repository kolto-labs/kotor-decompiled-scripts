#include "k_inc_utility"

void main() {
	int nParam1 = GetScriptParameter(1);
	switch (nParam1) {
		case 0:
			AurPostString("a_vroo_rescue", 5, 6, 5.0);
			SetLocalBoolean(GetObjectByTag("npc_vrook", 0), 50, 1);
			UT_DarkMed(GetPCSpeaker());
			break;
	}
}
