#include "k_inc_generic"
#include "k_inc_utility"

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
