#include "k_inc_glob_party"

int StartingConditional() {
	int int1;
	int int2;
	int1 = 0;
	while ((int1 < 3)) {
		{
			object oNPC = GetPartyMemberByIndex(int1);
			if (GetIsObjectValid(oNPC)) {
			object oBodyItem = GetItemInSlot(1, oNPC);
			if (GetIsObjectValid(oBodyItem)) {
				string sTag = GetTag(oBodyItem);
				if ((sTag == "dancersoutfit")) {
					AurPostString(("Currently wearing: " + GetTag(oBodyItem)), 5, 20, 10.0);
					if ((oNPC == GetFirstPC())) {
						SetGlobalNumber("303NAR_Dancer", 1);
						return 1;
					}
					else {
						if ((GetNPCConstant(GetTag(oNPC)) == 7)) {
							SetGlobalNumber("303NAR_Dancer", 2);
							return 1;
						}
						else {
							if ((GetNPCConstant(GetTag(oNPC)) == 4)) {
								SetGlobalNumber("303NAR_Dancer", 3);
								return 1;
							}
						}
					}
				}
			}
			}
		}
		(int1++);
	}
	return 0;
}
