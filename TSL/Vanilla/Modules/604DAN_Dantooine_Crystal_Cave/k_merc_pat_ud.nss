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
								UT_DarkMed(GetFirstPC());
								int int3;
								object oG_kin_assassin;
								int3 = 0;
								while ((int3 <= 1)) {
									oG_kin_assassin = GetObjectByTag("g_kin_assassin", int3);
									if (GetIsObjectValid(oG_kin_assassin)) {
										AssignCommand(oG_kin_assassin, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 0));
										ChangeToStandardFaction(oG_kin_assassin, 1);
									}
									(int3++);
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
