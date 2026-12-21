#include "k_inc_generic"
#include "k_inc_tar"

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
											if ((nUser == 2000)) {
												Db_PostString("CALO LEAVE", 5, 5, 5.0);
												GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 0);
												TAR_MarkForCleanup(OBJECT_SELF);
												ActionMoveToObject(GetObjectByTag("p_exit", 0), 0, 1.0);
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
