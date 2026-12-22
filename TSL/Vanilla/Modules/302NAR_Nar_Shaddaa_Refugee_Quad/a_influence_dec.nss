void main() {
	int nInfluenceLow = 2;
	int nInfluenceMedium = 6;
	int nInfluenceHigh = 12;
	int nNPC = GetScriptParameter(1);
	int nImpact = GetScriptParameter(2);
	int nInfluenceChange;
	switch (nImpact) {
		case 1:
			nInfluenceChange = nInfluenceLow;
			break;
		case 2:
			nInfluenceChange = nInfluenceMedium;
			break;
		case 3:
			nInfluenceChange = nInfluenceHigh;
			break;
			nInfluenceChange = nInfluenceMedium;
	}
	ModifyInfluence(nNPC, (-nInfluenceChange));
}
