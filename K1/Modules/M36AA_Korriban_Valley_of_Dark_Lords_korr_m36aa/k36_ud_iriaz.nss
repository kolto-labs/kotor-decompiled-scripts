#include "k_inc_generic"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
	}
	else {
		if ((nUser == 1002)) {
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
								object oKor36_tukata1 = GetObjectByTag("kor36_tukata1", 0);
								object oKor36_tukata2 = GetObjectByTag("kor36_tukata2", 0);
								object oKor36_tukata3 = GetObjectByTag("kor36_tukata3", 0);
								if (GetIsObjectValid(oKor36_tukata1)) {
									ChangeToStandardFaction(oKor36_tukata1, 1);
								}
								if (GetIsObjectValid(oKor36_tukata2)) {
									ChangeToStandardFaction(oKor36_tukata2, 1);
								}
								if (GetIsObjectValid(oKor36_tukata3)) {
									ChangeToStandardFaction(oKor36_tukata3, 1);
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
