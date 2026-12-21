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
								object oEnd01_sceneobj01 = GetObjectByTag("end01_sceneobj01", 0);
								string string3 = "end_sith2";
								string string4 = "end_sith3";
								string string5 = "end_soldier1";
								string string6 = "end_soldier2";
								int int3;
								if ((sTag == string3)) {
									int3 = 26;
								}
								else {
									if ((sTag == string4)) {
										int3 = 23;
									}
									else {
										if ((sTag == string5)) {
											int3 = 24;
										}
										else {
											if ((sTag == string6)) {
												int3 = 22;
											}
										}
									}
								}
								DelayCommand(0.5, SetDialogPlaceableCamera(int3));
								ExecuteScript("k_pend_newjump", GetFirstPC(), 0xFFFFFFFF);
								AssignCommand(oEnd01_sceneobj01, DelayCommand(2.2, ActionResumeConversation()));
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
