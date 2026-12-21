#include "k_inc_generic"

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
								object oSta45c_cutscene2 = GetObjectByTag("sta45c_cutscene2", 0);
								AssignCommand(oSta45c_cutscene2, ActionResumeConversation());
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
											if ((nUser == 345)) {
												object oSta_45darthMalak = GetObjectByTag("sta_45darthMalak", 0);
												effect efBeam = EffectBeam(2026, oSta_45darthMalak, 0, 0);
												ApplyEffectToObject(1, efBeam, OBJECT_SELF, 2.0);
												DelayCommand(2.0, ApplyEffectToObject(0, EffectDeath(0, 1), OBJECT_SELF, 0.0));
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
