#include "k_inc_end"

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
								string sTag = GetTag(OBJECT_SELF);
								object oEnd01_sceneobj01 = GetObjectByTag("end01_sceneobj01", 0);
								string string3 = "end_sith2";
								string string4 = "end_sith3";
								string string5 = "end_soldier1";
								string string6 = "end_soldier2";
								int int3;
								if (sTag == string3) {
									int3 = 26;
								}
								else {
									if (sTag == string4) {
										int3 = 23;
									}
									else {
										if (sTag == string5) {
											int3 = 24;
										}
										else {
											if (sTag == string6) {
												int3 = 22;
											}
										}
									}
								}
								DelayCommand(0.5, SetDialogPlaceableCamera(int3));
								AssignCommand(oEnd01_sceneobj01, DelayCommand(2.2, ActionResumeConversation()));
								object oPC = GetFirstPC();
								object object5 = GetTrask();
								int nCurHP = GetCurrentHitPoints(oPC);
								int nMaxHP = GetMaxHitPoints(oPC);
								int int8 = GetCurrentHitPoints(object5);
								int int10 = GetMaxHitPoints(object5);
								int nGlobal = GetGlobalNumber("END_ROOM3_DEAD");
								if (nGlobal >= 1) {
									SetTraskState(TRASK_ROOM3_DONE);
									SetLocked(GetObjectByTag("end_door05", 0), 0);
									if ((int8 < int10) || (nCurHP < nMaxHP)) {
										CancelCombat(GetTrask());
										CancelCombat(GetFirstPC());
										DelayCommand(1.0, TalkTrask());
									}
								}
								SetGlobalNumber("END_ROOM3_DEAD", (nGlobal + 1));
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
