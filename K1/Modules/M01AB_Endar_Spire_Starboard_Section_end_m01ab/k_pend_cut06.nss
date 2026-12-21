#include "k_inc_end"

void main() {
	ApplyEffectToObject(0, CorridorExplosion(), OBJECT_SELF, 0.0);
	SetGlobalNumber("END_TRASK_DLG", 10);
}
