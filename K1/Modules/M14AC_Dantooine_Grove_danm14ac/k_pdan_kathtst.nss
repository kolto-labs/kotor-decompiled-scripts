#include "k_inc_dan"

void main() {
	int nUser = GetUserDefinedEventNumber();
	AurPostString(("event " + IntToString(nUser)), 5, 4, 5.0);
	if (nUser = 10) {
		ActionPlayAnimation(22, 1.0, 30.0);
		ActionDoCommand(SignalEvent(OBJECT_SELF, EventUserDefined(10)));
	}
	else {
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
												if ((nUser == HOSTILE_RETREAT)) {
													AurPostString("flee attempt", 5, 5, 5.0);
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
