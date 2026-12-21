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
								if ((!GetLocalBoolean(GetObjectByTag("exit_door", 0), 60))) {
									SetLocalBoolean(GetObjectByTag("exit_door", 0), 60, 1);
								}
								else {
									if ((!GetLocalBoolean(GetObjectByTag("anc_terminal", 0), 50))) {
										object oFake_mira = GetObjectByTag("fake_mira", 0);
										AurPostString("Dialogue Should Trigger", 5, 5, 5.0);
										object oG_assassindrd01 = GetObjectByTag("g_assassindrd01", 0);
										if (GetLocalBoolean(oG_assassindrd01, 50)) {
											SetLocalBoolean(oG_assassindrd01, 49, 1);
											SetLocalBoolean(oG_assassindrd01, 50, 0);
											AssignCommand(oG_assassindrd01, ClearAllActions());
										}
										DelayCommand(2.5, AssignCommand(oFake_mira, ActionStartConversation(GetFirstPC(), "cnpc_do", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
									}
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
