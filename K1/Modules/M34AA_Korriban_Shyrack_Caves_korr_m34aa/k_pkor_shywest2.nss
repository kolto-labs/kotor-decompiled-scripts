#include "k_inc_kor34"

void main() {
	if ((!GetGlobalBoolean("KOR_CAVE_ACTIVE"))) {
		SpawnCaveEncounter("k34_enc_shywyrm", "k34_way_shywst2a", "k34_way_shywst2b", "k34_trg_shywyrm4");
	}
}
