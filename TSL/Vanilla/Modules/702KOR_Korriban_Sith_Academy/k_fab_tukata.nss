#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
		if ((!GetLocalBoolean(GetObjectByTag("computer_train", 0), 50))) {
			ActionPlayAnimation(10074, 1.0, 10.0);
		}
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
								object oComputer_train = GetObjectByTag("computer_train", 0);
								int nLocal = GetLocalNumber(oComputer_train, 20);
								SetLocalNumber(oComputer_train, 20, (nLocal + 1));
								AurPostString(("Tukata killed = " + IntToString((nLocal + 1))), 5, 5, 5.0);
								if ((nLocal == 4)) {
									SetLocalBoolean(oComputer_train, 51, 1);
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
										else {
											if ((nUser == 1011)) {
											}
											else {
												if ((nUser == HOSTILE_RETREAT)) {
													UT_ReturnToBase("wp_homebase");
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
	}
}
