#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	object oSta_cutscene2 = GetObjectByTag("sta_cutscene2", 0);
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
						if ((GetGlobalNumber("STA_JEDI_ATTACK") == 10)) {
							SetMinOneHP(OBJECT_SELF, 0);
							DelayCommand(0.1, ApplyEffectToObject(0, EffectDeath(0, 1), OBJECT_SELF, 0.0));
						}
					}
					else {
						if ((nUser == 1006)) {
						}
						else {
							if ((nUser == 1007)) {
								object oK_sta_darkjedi1 = GetObjectByTag("k_sta_darkjedi1", 0);
								ChangeToStandardFaction(oK_sta_darkjedi1, 5);
								DelayCommand(0.2, SetDialogPlaceableCamera(21));
								AssignCommand(oSta_cutscene2, DelayCommand(2.1, ActionResumeConversation()));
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
