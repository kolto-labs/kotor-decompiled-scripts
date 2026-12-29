void main() {
	int nGlobal = GetGlobalNumber("101PER_Sion_Arrives");
	if (nGlobal == 1) {
		int nGlobal2 = GetGlobalNumber("101PER_Spawn_Ass2");
		if (nGlobal2 == 0) {
			SetEncounterActive(1, OBJECT_SELF);
			SetGlobalNumber("101PER_Spawn_Ass2", 1);
		}
	}
}
