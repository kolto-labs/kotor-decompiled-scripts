#include "k_inc_generic"
#include "k_inc_utility"

int intGLOB_145 = 24;

int sub1() {
	object oK37_inv_statue = GetObjectByTag("k37_inv_statue", 0);
	return UT_GetPlotBooleanFlag(oK37_inv_statue, SW_PLOT_BOOLEAN_01);
}

void main() {
	int int1 = GetUserDefinedEventNumber();
	if (int1 == 1001) {
	}
	else {
		if (int1 == 1002) {
		}
		else {
			if (int1 == 1003) {
			}
			else {
				if (int1 == 1004) {
				}
				else {
					if (int1 == 1005) {
					}
					else {
						if (int1 == 1006) {
						}
						else {
							if (int1 == 1007) {
								object oK37_dr_freedon = GetObjectByTag("k37_dr_freedon", 0);
								SetLocked(oK37_dr_freedon, 0);
								if (!sub1()) {
									AddJournalQuestEntry("kor37_ajuntapall", 20, 0);
									GivePlotXP("kor37_ajuntapall", 50);
								}
								object oK37_snd_appear = GetObjectByTag("k37_snd_appear", 0);
								SoundObjectPlay(oK37_snd_appear);
								DelayCommand(0.5, DestroyObject(OBJECT_SELF, 0.0, 0, 0.0));
							}
							else {
								if (int1 == 1008) {
								}
								else {
									if (int1 == 1009) {
									}
									else {
										if (int1 == 1010) {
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
