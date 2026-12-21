#include "k_inc_end"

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
								string sTag = GetTag(OBJECT_SELF);
								object oEnd01_sceneobj02 = GetObjectByTag("end01_sceneobj02", 0);
								string string3 = "end_sith2";
								string string4 = "end_cut2_sith5";
								string string5 = "end_cut2_soldier4";
								string string6 = "end_soldier2";
								location lLocation = GetLocation(GetObjectByTag("end_grenade", 0));
								object oEnd_cut2_soldier1 = GetObjectByTag("end_cut2_soldier1", 0);
								object oEnd_cut2_soldier2 = GetObjectByTag("end_cut2_soldier2", 0);
								object oEnd_cut2_soldier3 = GetObjectByTag("end_cut2_soldier3", 0);
								object oEnd_cut2_sith2 = GetObjectByTag("end_cut2_sith2", 0);
								object oEnd_cut2_sith3 = GetObjectByTag("end_cut2_sith3", 0);
								object oEnd_cut2_sith5 = GetObjectByTag("end_cut2_sith5", 0);
								int int3;
								if ((sTag == string3)) {
									int3 = 26;
								}
								else {
									if ((sTag == string4)) {
										int3 = 35;
										DelayCommand(1.0, AssignCommand(oEnd_cut2_soldier1, CutsceneAttack(oEnd_cut2_sith2, 239, 4, 0)));
									}
									else {
										if ((sTag == string5)) {
											int3 = 34;
											AssignCommand(oEnd_cut2_sith3, DelayCommand(0.7, ActionMoveToLocation(lLocation, 1)));
										}
										else {
											if ((sTag == string6)) {
												int3 = 22;
											}
										}
									}
								}
								DelayCommand(0.5, SetDialogPlaceableCamera(int3));
								AssignCommand(oEnd01_sceneobj02, DelayCommand(2.2, ActionResumeConversation()));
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
