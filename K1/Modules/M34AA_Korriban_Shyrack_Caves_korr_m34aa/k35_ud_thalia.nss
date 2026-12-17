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
								int int3 = (GetGlobalNumber("KOR_RENSITH_DEAD") + 1);
								SetGlobalNumber("KOR_RENSITH_DEAD", int3);
								if ((int3 >= 3)) {
									SetGlobalNumber("KOR_RENEGADE_DEAL", 2);
									AddJournalQuestEntry("kor35_renegadesith", 30, 0);
									GivePlotXP("kor35_renegadesith", 75);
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
