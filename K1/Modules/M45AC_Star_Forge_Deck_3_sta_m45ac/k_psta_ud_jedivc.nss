#include "k_inc_generic"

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
								object oSta45c_cutscene2 = GetObjectByTag("sta45c_cutscene2", 0);
								AssignCommand(oSta45c_cutscene2, ActionResumeConversation());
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
										else {
											if (int1 == 345) {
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
