#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
		if (GetLocalBoolean(OBJECT_SELF, 30)) {
			ClearAllActions();
			object oLeader = GetPartyLeader();
			vector vRandom = GetRandomDestination(oLeader, 2);
			ActionMoveToLocation(Location(vRandom, GetFacing(oLeader)), 1);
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
											if ((nUser == 1011)) {
												if (GetLocalBoolean(OBJECT_SELF, 30)) {
													ClearAllActions();
													object object3 = GetPartyLeader();
													vector struct4 = GetRandomDestination(object3, 2);
													ActionMoveToLocation(Location(struct4, GetFacing(object3)), 1);
												}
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
}
