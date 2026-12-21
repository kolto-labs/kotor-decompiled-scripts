#include "k_inc_debug"
#include "k_inc_gen_early"
#include "k_inc_utility"

void main() {
	int nEvent = GetUserDefinedEventNumber();
	if ((nEvent == 1001)) {
		object oNearest = GetNearestCreature(3, 1, GetPartyMemberByIndex(0), 1, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF);
		if (((GetIsObjectValid(oNearest) && GetObjectSeen(oNearest, OBJECT_SELF)) && (GetStandardFaction(OBJECT_SELF) != 1))) {
			ChangeToStandardFaction(OBJECT_SELF, 1);
			GN_DetermineCombatRound(OBJECT_INVALID);
		}
	}
	else {
		if ((nEvent == 1002)) {
		}
		else {
			if ((nEvent == 1003)) {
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
											if ((nEvent == 1011)) {
											}
											else {
												if ((nEvent == HOSTILE_RETREAT)) {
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
