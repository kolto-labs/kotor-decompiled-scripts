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
												if ((nUser == 2222)) {
													object oK_sta_sithfreeze = GetObjectByTag("k_sta_sithfreeze", 0);
													object oK_sta_sithfreeze2 = GetObjectByTag("k_sta_sithfreeze2", 0);
													object oK_sta_sithfreeze3 = GetObjectByTag("k_sta_sithfreeze3", 0);
													if (((((!GetIsObjectValid(oK_sta_sithfreeze)) || GetIsDead(oK_sta_sithfreeze)) && ((!GetIsObjectValid(oK_sta_sithfreeze2)) || GetIsDead(oK_sta_sithfreeze2))) && ((!GetIsObjectValid(oK_sta_sithfreeze3)) || GetIsDead(oK_sta_sithfreeze3)))) {
														ApplyEffectToObject(0, EffectVisualEffect(6002, 0), GetFirstPC(), 0.0);
														ClearAllEffects();
														SetLocked(OBJECT_SELF, 0);
														ActionOpenDoor(OBJECT_SELF);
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
}
