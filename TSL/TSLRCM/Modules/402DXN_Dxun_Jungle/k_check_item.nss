void main() {
	object oEntering = GetEnteringObject();
	if (oEntering == GetFirstPC()) {
		object oTo_401 = GetObjectByTag("To_401", 0);
		if ((!GetLocalBoolean(oTo_401, 50)) && GetIsObjectValid(GetItemPossessedBy(GetFirstPC(), "PhasePulseConverterAssembly"))) {
			SetLocalBoolean(oTo_401, 50, 1);
			int nGlobal = GetGlobalNumber("402DXN_PPC_Count");
			SetGlobalNumber("402DXN_PPC_Count", (nGlobal + 1));
			AddJournalQuestEntry("tcannoks", ((nGlobal + 2) * 10), 0);
		}
		if ((!GetLocalBoolean(oTo_401, 51)) && GetIsObjectValid(GetItemPossessedBy(GetFirstPC(), "PhasePulseConverterCore"))) {
			SetLocalBoolean(oTo_401, 51, 1);
			int nGlobal2 = GetGlobalNumber("402DXN_PPC_Count");
			SetGlobalNumber("402DXN_PPC_Count", (nGlobal2 + 1));
			AddJournalQuestEntry("tcannoks", ((nGlobal2 + 2) * 10), 0);
		}
		if ((!GetLocalBoolean(oTo_401, 52)) && GetIsObjectValid(GetItemPossessedBy(GetFirstPC(), "PhasePulseConverterPS"))) {
			SetLocalBoolean(oTo_401, 52, 1);
			int nGlobal3 = GetGlobalNumber("402DXN_PPC_Count");
			SetGlobalNumber("402DXN_PPC_Count", (nGlobal3 + 1));
			AddJournalQuestEntry("tcannoks", ((nGlobal3 + 2) * 10), 0);
		}
		if ((!GetLocalBoolean(oTo_401, 53)) && GetIsObjectValid(GetItemPossessedBy(GetFirstPC(), "zakkeg_ear"))) {
			SetLocalBoolean(oTo_401, 53, 1);
			AddJournalQuestEntry("zchallenge", 30, 0);
		}
	}
}
