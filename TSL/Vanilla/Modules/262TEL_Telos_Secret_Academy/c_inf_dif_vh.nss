int GetInfluenceDifference(int nFirstNPC, int nSecondNPC) {
	int nFirstInfluence = GetInfluence(nFirstNPC);
	int nSecondInfluence = GetInfluence(nSecondNPC);
	return (nFirstInfluence - nSecondInfluence);
}

int StartingConditional() {
	if ((GetInfluenceDifference(NPC_VISAS, NPC_HANDMAIDEN) >= 30)) {
		return 1;
	}
	else {
		return 0;
	}
}
