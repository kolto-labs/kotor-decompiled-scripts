#include "k_inc_generic"
#include "k_inc_utility"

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
								object oKas24_joleespeak = GetObjectByTag("kas24_joleespeak", 0);
								int nGlobal = GetGlobalNumber("kas_JoleeKatarn");
								switch (nGlobal) {
									case 0:
										SetGlobalNumber("kas_JoleeKatarn", (GetGlobalNumber("kas_JoleeKatarn") + 1));
										SetDialogPlaceableCamera(15);
										break;
									case 1:
										SetGlobalNumber("kas_JoleeKatarn", (GetGlobalNumber("kas_JoleeKatarn") + 1));
										SetDialogPlaceableCamera(16);
										break;
									case 2:
										SetGlobalNumber("kas_JoleeKatarn", (GetGlobalNumber("kas_JoleeKatarn") + 1));
										SetDialogPlaceableCamera(17);
										break;
									case 3:
										SetGlobalNumber("kas_JoleeKatarn", (GetGlobalNumber("kas_JoleeKatarn") + 1));
										AssignCommand(oKas24_joleespeak, ActionResumeConversation());
										break;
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
