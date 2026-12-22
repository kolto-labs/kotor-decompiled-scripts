#include "k_inc_generic"

void main() {
	int int1 = GetUserDefinedEventNumber();
	if (int1 == 1001) {
	}
	else {
		if (int1 == 1002) {
			object oPC = GetFirstPC();
			if (GetLastPerceived() == oPC) {
			}
		}
		else {
			if (int1 == 1003) {
			}
			else {
				if (int1 == 1004) {
				}
				else {
					if (int1 == 1005) {
					}
					else {
						if (int1 == 1006) {
						}
						else {
							if (int1 == 1007) {
								int int3 = (GetGlobalNumber("KOR_WAR_DEAD") + 1);
								SetGlobalNumber("KOR_WAR_DEAD", int3);
								if (int3 >= 17) {
									object oK38a_door_locked = GetObjectByTag("k38a_door_locked", 0);
									SetLocked(oK38a_door_locked, 0);
								}
							}
							else {
								if (int1 == 1008) {
								}
								else {
									if (int1 == 1009) {
									}
									else {
										if (int1 == 1010) {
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
