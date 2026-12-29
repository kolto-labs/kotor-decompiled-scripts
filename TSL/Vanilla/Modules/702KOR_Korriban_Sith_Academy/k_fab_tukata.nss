#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int int1 = GetUserDefinedEventNumber();
	if ((int1 == 1001)) {
		if ((!GetLocalBoolean(GetObjectByTag("computer_train", 0), 50))) {
			ActionPlayAnimation(10074, 1.0, 10.0);
		}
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
								object oComputer_train = GetObjectByTag("computer_train", 0);
								int nLocal = GetLocalNumber(oComputer_train, 20);
								SetLocalNumber(oComputer_train, 20, (nLocal + 1));
								AurPostString(("Tukata killed = " + IntToString((nLocal + 1))), 5, 5, 5.0);
								if ((nLocal == 4)) {
									SetLocalBoolean(oComputer_train, 51, 1);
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
										else {
											if ((int1 == 1011)) {
											}
											else {
												if ((int1 == HOSTILE_RETREAT)) {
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
