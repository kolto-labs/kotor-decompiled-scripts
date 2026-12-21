int RollControlPower() {
	int nRoll = d2(1);
	int nPower = 0;
	if ((nRoll == 1)) {
		nPower = FORCE_POWER_CHOKE;
	}
	else {
		nPower = FORCE_POWER_HOLD;
	}
	return nPower;
}

void main() {
	object oPC = GetFirstPC();
	object oFirstPartyMember = GetPartyMemberByIndex(0);
	object oSecondPartyMember = GetPartyMemberByIndex(1);
	object oThirdPartyMember = GetPartyMemberByIndex(2);
	if ((oPC == oFirstPartyMember)) {
		if (GetIsDebilitated(oSecondPartyMember)) {
			if (GetIsDebilitated(oThirdPartyMember)) {
				ActionAttack(oFirstPartyMember, 0);
			}
			else {
				ActionCastSpellAtObject(RollControlPower(), oThirdPartyMember, 0, 0, 0, 0, 0);
			}
		}
		else {
			ActionCastSpellAtObject(RollControlPower(), oSecondPartyMember, 0, 0, 0, 0, 0);
		}
	}
	else {
		if ((oPC == oSecondPartyMember)) {
			if (GetIsDebilitated(oFirstPartyMember)) {
				if (GetIsDebilitated(oThirdPartyMember)) {
					ActionAttack(oSecondPartyMember, 0);
				}
				else {
					ActionCastSpellAtObject(RollControlPower(), oThirdPartyMember, 0, 0, 0, 0, 0);
				}
			}
			else {
				ActionCastSpellAtObject(RollControlPower(), oFirstPartyMember, 0, 0, 0, 0, 0);
			}
		}
		else {
			if ((oPC == oThirdPartyMember)) {
				if (GetIsDebilitated(oFirstPartyMember)) {
					if (GetIsDebilitated(oSecondPartyMember)) {
						ActionAttack(oThirdPartyMember, 0);
					}
					else {
						ActionCastSpellAtObject(RollControlPower(), oSecondPartyMember, 0, 0, 0, 0, 0);
					}
				}
				else {
					ActionCastSpellAtObject(RollControlPower(), oFirstPartyMember, 0, 0, 0, 0, 0);
				}
			}
		}
	}
}
