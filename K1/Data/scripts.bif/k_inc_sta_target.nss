// Recovered from three Star Forge encounter scripts.

object STA_GetEncounterTarget(int bExcludeDebilitated) {
	object oFirstPartyMember = GetPartyMemberByIndex(0);
	object oSecondPartyMember = GetPartyMemberByIndex(1);
	object oThirdPartyMember = GetPartyMemberByIndex(2);
	object oTarget;
	int nEligible = 0;
	int nRandom;
	int bFirstEligible = 0;
	int bSecondEligible = 0;
	int bThirdEligible = 0;
	if ((GetIsObjectValid(oSecondPartyMember) && (GetCurrentHitPoints(oSecondPartyMember) > 0))) {
		if (((bExcludeDebilitated == 0) || (!GetIsDebilitated(oSecondPartyMember)))) {
			(nEligible++);
			bSecondEligible = 1;
		}
	}
	if ((GetIsObjectValid(oThirdPartyMember) && (GetCurrentHitPoints(oThirdPartyMember) > 0))) {
		if (((bExcludeDebilitated == 0) || (!GetIsDebilitated(oSecondPartyMember)))) {
			(nEligible++);
			bThirdEligible = 1;
		}
	}
	if ((GetIsObjectValid(oFirstPartyMember) && (GetCurrentHitPoints(oFirstPartyMember) > 0))) {
		if (((bExcludeDebilitated == 0) || (!GetIsDebilitated(oSecondPartyMember)))) {
			(nEligible++);
			bFirstEligible = 1;
		}
	}
	if ((nEligible == 0)) {
		oTarget = OBJECT_INVALID;
	}
	else {
		if ((nEligible == 1)) {
			if ((bSecondEligible == 1)) {
				oTarget = oSecondPartyMember;
			}
			else {
				if ((bThirdEligible == 1)) {
					oTarget = oThirdPartyMember;
				}
				else {
					if ((bFirstEligible == 1)) {
						oTarget = oFirstPartyMember;
					}
				}
			}
		}
		else {
			if ((nEligible == 2)) {
				nRandom = d100(1);
				if (((bFirstEligible == 1) && (bSecondEligible == 1))) {
					if ((nRandom > 50)) {
						oTarget = oFirstPartyMember;
					}
					else {
						oTarget = oSecondPartyMember;
					}
				}
				else {
					if (((bFirstEligible == 1) && (bThirdEligible == 1))) {
						if ((nRandom > 50)) {
							oTarget = oFirstPartyMember;
						}
						else {
							oTarget = oThirdPartyMember;
						}
					}
					else {
						if (((bSecondEligible == 1) && (bThirdEligible == 1))) {
							if ((nRandom > 50)) {
								oTarget = oSecondPartyMember;
							}
							else {
								oTarget = oThirdPartyMember;
							}
						}
					}
				}
			}
			else {
				if ((nEligible == 3)) {
					nRandom = d100(1);
					if ((nRandom <= 33)) {
						oTarget = oFirstPartyMember;
					}
					else {
						if (((nRandom > 33) && (nRandom <= 66))) {
							oTarget = oSecondPartyMember;
						}
						else {
							if (((nRandom > 66) && (nRandom <= 100))) {
								oTarget = oThirdPartyMember;
							}
						}
					}
				}
			}
		}
	}
	if (GetSoloMode()) {
		oTarget = oFirstPartyMember;
	}
	return oTarget;
}
