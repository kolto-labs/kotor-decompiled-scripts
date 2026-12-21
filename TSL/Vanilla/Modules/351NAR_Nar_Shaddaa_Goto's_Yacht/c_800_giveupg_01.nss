int StartingConditional() {
	int nUpgrade = GetScriptParameter(1);
	int nSelection = GetScriptParameter(2);
	effect eDexterity = EffectAbilityIncrease(1, 1);
	effect eIntelligence = EffectAbilityIncrease(3, 1);
	switch (nUpgrade) {
		case 1: {
			int bT3M4 = (IsNPCPartyMember(8) && (!GetGlobalNumber("800DRO_Upg_T3M4_01")));
			int bG0T0 = (IsNPCPartyMember(3) && (!GetGlobalNumber("800DRO_Upg_G0T0_01")));
			int bHK47 = (IsNPCPartyMember(5) && (!GetGlobalNumber("800DRO_Upg_HK47_01")));
			switch (nSelection) {
				case 1:
					if (bT3M4 && !bG0T0 && !bHK47) {
						ApplyEffectToObject(2, eDexterity, GetObjectByTag("T3M4", 0), 0.0);
						SetGlobalNumber("800DRO_Upg_T3M4_01", 1);
						return TRUE;
					}
					return FALSE;
				case 2:
					if (!bT3M4 && bG0T0 && !bHK47) {
						ApplyEffectToObject(2, eDexterity, GetObjectByTag("G0T0", 0), 0.0);
						SetGlobalNumber("800DRO_Upg_G0T0_01", 1);
						return TRUE;
					}
					return FALSE;
				case 3:
					if (!bT3M4 && !bG0T0 && bHK47) {
						ApplyEffectToObject(2, eDexterity, GetObjectByTag("HK47", 0), 0.0);
						SetGlobalNumber("800DRO_Upg_HK47_01", 1);
						return TRUE;
					}
					return FALSE;
				case 4:
					if (bT3M4 && bG0T0) {
						ApplyEffectToObject(2, eDexterity, GetObjectByTag("T3M4", 0), 0.0);
						ApplyEffectToObject(2, eDexterity, GetObjectByTag("G0T0", 0), 0.0);
						SetGlobalNumber("800DRO_Upg_T3M4_01", 1);
						SetGlobalNumber("800DRO_Upg_G0T0_01", 1);
						return TRUE;
					}
					return FALSE;
				case 5:
					if (bT3M4 && bHK47) {
						ApplyEffectToObject(2, eDexterity, GetObjectByTag("T3M4", 0), 0.0);
						ApplyEffectToObject(2, eDexterity, GetObjectByTag("HK47", 0), 0.0);
						SetGlobalNumber("800DRO_Upg_T3M4_01", 1);
						SetGlobalNumber("800DRO_Upg_HK47_01", 1);
						return TRUE;
					}
					return FALSE;
				case 6:
					if (bHK47 && bG0T0) {
						ApplyEffectToObject(2, eDexterity, GetObjectByTag("HK47", 0), 0.0);
						ApplyEffectToObject(2, eDexterity, GetObjectByTag("G0T0", 0), 0.0);
						SetGlobalNumber("800DRO_Upg_HK47_01", 1);
						SetGlobalNumber("800DRO_Upg_G0T0_01", 1);
						return TRUE;
					}
					return FALSE;
			}
			return FALSE;
		}
		case 2: {
			int bT3M4 = (IsNPCPartyMember(8) && (!GetGlobalNumber("800DRO_Upg_T3M4_01")));
			int bG0T0 = (IsNPCPartyMember(3) && (!GetGlobalNumber("800DRO_Upg_G0T0_01")));
			int bHK47 = (IsNPCPartyMember(5) && (!GetGlobalNumber("800DRO_Upg_HK47_01")));
			switch (nSelection) {
				case 1:
					if (bT3M4 && !bG0T0 && !bHK47) {
						ApplyEffectToObject(2, eIntelligence, GetObjectByTag("T3M4", 0), 0.0);
						SetGlobalNumber("800DRO_Upg_T3M4_02", 1);
						return TRUE;
					}
					return FALSE;
				case 2:
					if (!bT3M4 && bG0T0 && !bHK47) {
						ApplyEffectToObject(2, eIntelligence, GetObjectByTag("G0T0", 0), 0.0);
						SetGlobalNumber("800DRO_Upg_G0T0_02", 1);
						return TRUE;
					}
					return FALSE;
				case 3:
					if (!bT3M4 && !bG0T0 && bHK47) {
						ApplyEffectToObject(2, eIntelligence, GetObjectByTag("HK47", 0), 0.0);
						SetGlobalNumber("800DRO_Upg_HK47_02", 1);
						return TRUE;
					}
					return FALSE;
				case 4:
					if (bT3M4 && bG0T0) {
						ApplyEffectToObject(2, eIntelligence, GetObjectByTag("T3M4", 0), 0.0);
						ApplyEffectToObject(2, eIntelligence, GetObjectByTag("G0T0", 0), 0.0);
						SetGlobalNumber("800DRO_Upg_T3M4_02", 1);
						SetGlobalNumber("800DRO_Upg_G0T0_02", 1);
						return TRUE;
					}
					return FALSE;
				case 5:
					if (bT3M4 && bHK47) {
						ApplyEffectToObject(2, eIntelligence, GetObjectByTag("T3M4", 0), 0.0);
						ApplyEffectToObject(2, eIntelligence, GetObjectByTag("HK47", 0), 0.0);
						SetGlobalNumber("800DRO_Upg_T3M4_02", 1);
						SetGlobalNumber("800DRO_Upg_HK47_02", 1);
						return TRUE;
					}
					return FALSE;
				case 6:
					if (bHK47 && bG0T0) {
						ApplyEffectToObject(2, eIntelligence, GetObjectByTag("HK47", 0), 0.0);
						ApplyEffectToObject(2, eIntelligence, GetObjectByTag("G0T0", 0), 0.0);
						SetGlobalNumber("800DRO_Upg_HK47_02", 1);
						SetGlobalNumber("800DRO_Upg_G0T0_02", 1);
						return TRUE;
					}
					return FALSE;
			}
			return FALSE;
		}
	}
	return FALSE;
}
