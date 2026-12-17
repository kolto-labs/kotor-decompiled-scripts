#include "k_inc_generic"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
	}
	else {
		if ((nUser == 1002)) {
			object oPC = GetFirstPC();
			if ((GetLastPerceived() == oPC)) {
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
								int int3 = (GetGlobalNumber("KOR_WAR_DEAD") + 1);
								SetGlobalNumber("KOR_WAR_DEAD", int3);
								if ((int3 >= 17)) {
									object oK38a_door_locked = GetObjectByTag("k38a_door_locked", 0);
									SetLocked(oK38a_door_locked, 0);
								}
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
