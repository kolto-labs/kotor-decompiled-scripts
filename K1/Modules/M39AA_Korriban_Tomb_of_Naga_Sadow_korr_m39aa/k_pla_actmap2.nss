#include "k_inc_utility"

void main() {
	AddJournalQuestEntry("kor33_findstarmap", 40, 0);
	int nGlobal = GetGlobalNumber("K_STAR_MAP");
	int nGlobal2 = GetGlobalNumber("K_SWG_BASTILA");
	int nLocalBool = GetLocalBoolean(OBJECT_SELF, SW_PLOT_HAS_TALKED_TO);
	if (nLocalBool == 0) {
		SetLocalBoolean(OBJECT_SELF, SW_PLOT_HAS_TALKED_TO, 1);
		nGlobal = (nGlobal + 10);
		SetGlobalNumber("K_STAR_MAP", nGlobal);
		ActionPlayAnimation(200, 1.0, 0.0);
		if (nGlobal == 30) {
			if (nGlobal2 < 3) {
				SetGlobalNumber("K_SWG_BASTILA", 99);
			}
		}
		if (nGlobal == 40) {
			SetGlobalNumber("K_CAPTURED_LEV", 5);
			if (nGlobal2 < 5) {
				SetGlobalNumber("K_SWG_BASTILA", 99);
			}
		}
		if (nGlobal == 50) {
			SetGlobalNumber("K_KOTOR_MASTER", 30);
		}
	}
}
