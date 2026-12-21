#include "k_inc_kor34"

void main() {
	if (GetGlobalBoolean("KOR_CAVE_ACTIVE")) {
		SpawnCaveEncounter("k34_enc_shywyrm", "k34_way_shywrm1a", "k34_way_shywrm1b", "");
	}
}
