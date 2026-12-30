void main() {
	int nParam1 = GetScriptParameter(1);
	int nLocal = GetLocalNumber(OBJECT_SELF, 14);
	int nLocal2 = GetLocalNumber(OBJECT_SELF, 15);
	if (nParam1 == 0) {
		SetLocalBoolean(OBJECT_SELF, 49, 1);
	}
	if (nParam1 == 1) {
		SetLocalNumber(OBJECT_SELF, 14, 1);
		nLocal = 1;
	}
	SetLocalNumber(OBJECT_SELF, 15, (nLocal2++));
	SetLocalBoolean(OBJECT_SELF, 40, 1);
	if (nParam1 == 3) {
		PlayPazaak(3, "k_pato_donepzk", 0, 0, OBJECT_INVALID);
		return;
	}
	PlayPazaak(nLocal, "k_pato_donepzk", (nLocal * 250), 0, OBJECT_INVALID);
}
