int StartingConditional() {
	int nT3 = IsNPCPartyMember(8) && !GetGlobalNumber("800DRO_Upg_T3M4_01");
	int nHK = IsNPCPartyMember(5) && !GetGlobalNumber("800DRO_Upg_HK47_01");
	return nT3 && nHK;
}
