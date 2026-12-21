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
								string sSith2 = "end_sith2";
								string sSith3 = "end_sith3";
								string sSoldier1 = "end_soldier1";
								string sSoldier2 = "end_soldier2";
								int nCamera;
								if ((sTag == sSith2)) {
									nCamera = 26;
								}
								else {
									if ((sTag == sSith3)) {
										nCamera = 23;
									}
									else {
										if ((sTag == sSoldier1)) {
											nCamera = 24;
										}
										else {
											if ((sTag == sSoldier2)) {
												nCamera = 22;
											}
										}
									}
								}
								DelayCommand(0.5, SetDialogPlaceableCamera(nCamera));
								AssignCommand(oEnd01_sceneobj01, DelayCommand(2.2, ActionResumeConversation()));
								object oPC = GetFirstPC();
								object oTrask = GetTrask();
								int nCurHP = GetCurrentHitPoints(oPC);
								int nMaxHP = GetMaxHitPoints(oPC);
								int nCurrentHP = GetCurrentHitPoints(oTrask);
								int nTraskMaxHP = GetMaxHitPoints(oTrask);
								int nGlobal = GetGlobalNumber("END_ROOM3_DEAD");
								if ((nGlobal >= 1)) {
									SetTraskState(TRASK_ROOM3_DONE);
									SetLocked(GetObjectByTag("end_door05", 0), 0);
									if (((nCurrentHP < nTraskMaxHP) || (nCurHP < nMaxHP))) {
										CancelCombat(GetTrask());
										CancelCombat(GetFirstPC());
										DelayCommand(1.0, TalkTrask());
									}
								}
								SetGlobalNumber("END_ROOM3_DEAD", (nGlobal + 1));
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
