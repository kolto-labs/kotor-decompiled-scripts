#include "k_inc_generic"
#include "k_inc_utility"
#include "k_inc_tar_cre"

void main() {
	int nEvent = GetUserDefinedEventNumber();
	if ((nEvent == 1001)) {
	}
	else {
		if ((nEvent == 1002)) {
		}
		else {
			if ((nEvent == 1003)) {
				if ((!GN_GetIsFighting(OBJECT_SELF))) {
					TAR_CreatureActions(TAR_ALPHA_RAKGHOUL);
				}
			}
			else {
				if ((nEvent == 1004)) {
				}
				else {
					if ((nEvent == 1005)) {
					}
					else {
						if ((nEvent == 1006)) {
						}
						else {
							if ((nEvent == 1007)) {
							}
							else {
								if ((nEvent == 1008)) {
								}
								else {
									if ((nEvent == 1009)) {
									}
									else {
										if ((nEvent == 1010)) {
										}
										else {
											if ((nEvent == HOSTILE_RETREAT)) {
												UT_ReturnToBase("wp_homebase");
												SetCommandable(1, OBJECT_SELF);
												ActionDoCommand(TAR_CreatureActions(TAR_ALPHA_RAKGHOUL));
												SetCommandable(0, OBJECT_SELF);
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
