// Reconstructed from the shared party recovery routine in the Ebon Hawk and Onderon scripts.
void RevivePartyMembers() {
	int nIndex = 0;
	while (nIndex < 3) {
		{
			object oPartyMember = GetPartyMemberByIndex(nIndex);
			if (GetIsObjectValid(oPartyMember)) {
				if (GetCurrentHitPoints(oPartyMember) <= 0) {
					effect eResurrect = EffectResurrection(100);
					ApplyEffectToObject(DURATION_TYPE_INSTANT, eResurrect, oPartyMember, 0.0);
				}
			}
		}
		nIndex++;
	}
}
