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
						if ((GetGlobalNumber("STA_JEDI_ATTACK") == 6)) {
							DelayCommand(0.2, ApplyEffectToObject(0, EffectDeath(0, 1), OBJECT_SELF, 0.0));
						}
					}
					else {
						if ((int1 == 1006)) {
						}
						else {
							if ((int1 == 1007)) {
								object oSta_cutscene2 = GetObjectByTag("sta_cutscene2", 0);
								object oK_sta_darkjedi3 = GetObjectByTag("k_sta_darkjedi3", 0);
								ChangeToStandardFaction(oK_sta_darkjedi3, 5);
								DelayCommand(0.2, SetDialogPlaceableCamera(24));
								DelayCommand(0.93, SetDialogPlaceableCamera(23));
								AssignCommand(oSta_cutscene2, DelayCommand(3.8, ActionResumeConversation()));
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
