#include "k_inc_utility"

void main() {
	UT_DarkMed(GetFirstPC());
	SetGlobalNumber("EBO_SASHA_PLOT", 3);
	SetGlobalNumber("Ebo_Sasha_State", 99);
	ActionForceMoveToObject(GetObjectByTag("SashaExit", 0), 1, 1.0, 12.0);
	DestroyObject(OBJECT_SELF, 12.0, 0, 0.0);
}
