#include "k_inc_dan"

void main() {
	object oDan13_groveflee = GetObjectByTag("dan13_groveflee", 0);
	if (GetIsObjectValid(oDan13_groveflee)) {
		DestroyObject(oDan13_groveflee, 0.0, 0, 0.0);
	}
	ActionForceMoveToObject(GetObjectByTag("juhani_exit", 0), 1, 1.0, 30.0);
	ActionDoCommand(DestroyObject(OBJECT_SELF, 0.0, 0, 0.0));
	SetCommandable(0, OBJECT_SELF);
}
