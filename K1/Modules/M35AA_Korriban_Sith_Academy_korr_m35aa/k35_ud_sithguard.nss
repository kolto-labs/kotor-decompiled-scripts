#include "k_inc_generic"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
	}
	else {
		if ((nUser == 1002)) {
			object oPC = GetFirstPC();
			if (((GetLastPerceived() == oPC) && GetGlobalBoolean("KOR_ENTER_ARMORY"))) {
				object oKor35_pcroom = GetObjectByTag("kor35_pcroom", 0);
				AssignCommand(oPC, ActionJumpToObject(oKor35_pcroom, 1));
			}
		}
		else {
			if ((nUser == 1003)) {
			}
			else {
				if ((nUser == 1004)) {
				}
				else {
					if ((nUser == 1005)) {
					}
					else {
						if ((nUser == 1006)) {
						}
						else {
							if ((nUser == 1007)) {
							}
							else {
								if ((nUser == 1008)) {
								}
								else {
									if ((nUser == 1009)) {
									}
									else {
										if ((nUser == 1010)) {
										}
									}
								}
							}
						}
					}
				}
			}
		}
	}
}
