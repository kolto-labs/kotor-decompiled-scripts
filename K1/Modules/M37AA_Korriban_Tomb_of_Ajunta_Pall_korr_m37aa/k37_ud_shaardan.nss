#include "k_inc_generic"
#include "k_inc_kor37"

void SetShaardanStateGlobal(int nState) {
	SetGlobalNumber("KOR33_SHAARDAN", nState);
}

void main() {
	int nEvent = GetUserDefinedEventNumber();
	if ((nEvent == 1001)) {
	}
	else {
		if ((nEvent == 1002)) {
		}
		else {
			if ((nEvent == 1003)) {
			}
			else {
				if ((nEvent == 1004)) {
				}
				else {
					if ((nEvent == 1005)) {
					}
					else {
						if ((nEvent == 1006)) {
						}
						else {
							if ((nEvent == 1007)) {
								SetShaardanStateGlobal(5);
							}
							else {
								if ((nEvent == 1008)) {
								}
								else {
									if ((nEvent == 1009)) {
									}
									else {
										if ((nEvent == 1010)) {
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
