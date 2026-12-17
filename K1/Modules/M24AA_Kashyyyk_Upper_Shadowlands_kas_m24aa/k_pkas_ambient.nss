#include "k_inc_generic"

void main() {
	if ((GetTag(GetEnteringObject()) == "Rulan4")) {
		AssignCommand(GetEnteringObject(), GN_SetSpawnInCondition(SW_FLAG_AMBIENT_ANIMATIONS_MOBILE, 1));
		DestroyObject(OBJECT_SELF, 0.0, 0, 0.0);
	}
}
