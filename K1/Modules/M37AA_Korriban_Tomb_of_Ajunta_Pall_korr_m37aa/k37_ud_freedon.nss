#include "k_inc_generic"
#include "k_inc_kor37"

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
								object oK37_dr_freedon = GetObjectByTag("k37_dr_freedon", 0);
								SetLocked(oK37_dr_freedon, 0);
								if ((!GetStatueSwordCorrect())) {
									AddJournalQuestEntry("kor37_ajuntapall", 20, 0);
									GivePlotXP("kor37_ajuntapall", 50);
								}
								object oK37_snd_appear = GetObjectByTag("k37_snd_appear", 0);
								SoundObjectPlay(oK37_snd_appear);
								DelayCommand(0.5, DestroyObject(OBJECT_SELF, 0.0, 0, 0.0));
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
