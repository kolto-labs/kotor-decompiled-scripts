#include "k_inc_generic"
#include "k_inc_debug"

void main() {
	int int1 = GetUserDefinedEventNumber();
	if ((int1 == 1001)) {
	}
	else {
		if ((int1 == 1002)) {
		}
		else {
			if ((int1 == 1003)) {
			}
			else {
				if ((int1 == 1004)) {
				}
				else {
					if ((int1 == 1005)) {
					}
					else {
						if ((int1 == 1006)) {
						}
						else {
							if ((int1 == 1007)) {
								object object1;
								object oTar03_calotalker = GetObjectByTag("tar03_calotalker", 0);
								Db_PostString(("TAR_CALOBARFIGHT = " + IntToString(GetGlobalNumber("TAR_CALOBARFIGHT"))), 5, 5, 5.0);
								if ((GetGlobalNumber("TAR_CALOBARFIGHT") < 2)) {
									SetGlobalNumber("TAR_CALOBARFIGHT", (GetGlobalNumber("TAR_CALOBARFIGHT") + 1));
								}
								else {
									Db_PostString("FIGHT OVER", 5, 5, 5.0);
									SignalEvent(oTar03_calotalker, EventUserDefined(2000));
								}
							}
							else {
								if ((int1 == 1008)) {
								}
								else {
									if ((int1 == 1009)) {
									}
									else {
										if ((int1 == 1010)) {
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
