#include "k_inc_utility"

void main() {
	object oK33_shastudent1 = GetObjectByTag("k33_shastudent1", 0);
	object oK33_shastudent2 = GetObjectByTag("k33_shastudent2", 0);
	object oK33_shastudent3 = GetObjectByTag("k33_shastudent3", 0);
	UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
	UT_SetTalkedToBooleanFlag(oK33_shastudent1, 1);
	UT_SetTalkedToBooleanFlag(oK33_shastudent2, 1);
	UT_SetTalkedToBooleanFlag(oK33_shastudent3, 1);
}
