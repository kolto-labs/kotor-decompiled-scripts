#include "k_inc_tar"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
		if ((GetGlobalNumber("TAR_GAMMOREANS_RUN") > 1)) {
			ClearAllActions();
			TAR_MarkForCleanup(OBJECT_SELF);
			DelayCommand(12.0, DestroyObject(OBJECT_SELF, 0.0, 0, 0.0));
			UT_PlotMoveObject(GetObjectByTag("tar05_gamrun", 0), 1);
		}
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
								SetGlobalNumber("TAR_GAMMOREANS_RUN", (GetGlobalNumber("TAR_GAMMOREANS_RUN") + 1));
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
