#include "k_inc_kor34"

void main() {
	if ((!GetGlobalBoolean("KOR_CAVE_ACTIVE"))) {
		SpawnCaveEncounter("k34_enc_dire", "k34_way_tukwst2a", "k34_way_tukwst2b", "");
	}
}
