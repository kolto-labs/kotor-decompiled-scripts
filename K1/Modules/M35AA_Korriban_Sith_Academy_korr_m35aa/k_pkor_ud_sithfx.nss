#include "k_inc_generic_v1"
#include "k_inc_utility"

void main() {
	int int1 = GetUserDefinedEventNumber();
	object oNPC = GetPartyMemberByIndex(0);
	if (int1 == 1001) {
		if (!GetIsInCombat(OBJECT_SELF)) {
			object oK35_init_grdhost = GetObjectByTag("k35_init_grdhost", 0);
			if (!UT_GetPlotBooleanFlag(oK35_init_grdhost, SW_PLOT_BOOLEAN_01)) {
				ClearAllActions();
				ActionPlayAnimation(11, 0.25, 0.0);
			}
		}
	}
	else {
		if (int1 == 1002) {
			if (GetLastPerceived() == oNPC) {
			}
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
											if (int1 == 1011) {
											}
											else {
												if (int1 == 135) {
													ChangeToStandardFaction(OBJECT_SELF, 1);
													DelayCommand(0.5, GN_DetermineCombatRound(oNPC));
												}
												else {
													if (int1 == HOSTILE_RETREAT) {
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
}
