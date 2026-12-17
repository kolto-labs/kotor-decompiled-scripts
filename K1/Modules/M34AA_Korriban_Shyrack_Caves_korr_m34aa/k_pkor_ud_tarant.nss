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
								object oK34_way_terdead1 = GetObjectByTag("k34_way_terdead1", 0);
								object oK34_way_terdead2 = GetObjectByTag("k34_way_terdead2", 0);
								object oK34_way_terdead3 = GetObjectByTag("k34_way_terdead3", 0);
								object oK34_snd_shyrack = GetObjectByTag("k34_snd_shyrack", 0);
								location lLocation = GetLocation(oK34_way_terdead1);
								location location3 = GetLocation(oK34_way_terdead2);
								location location5 = GetLocation(oK34_way_terdead3);
								UT_CreateObject(1, "kor34_terenwyrm", lLocation);
								UT_CreateObject(1, "kor34_terenwyrm", location3);
								UT_CreateObject(1, "kor34_terenwyrm", location5);
								SoundObjectPlay(oK34_snd_shyrack);
								SetGlobalBoolean("G_Terentanek_Dead", 1);
								PlayRumblePattern(11);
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
