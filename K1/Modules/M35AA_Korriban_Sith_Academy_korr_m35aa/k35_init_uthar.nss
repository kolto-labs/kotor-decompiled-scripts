#include "k_inc_kor35"

// Byte code does not match
// Likely used a Korriban include that does not exist in the shipped game files.

int GetUtharTalked() {
	object oUthar = GetObjectByTag("kor35_utharwynn", 0);
	return UT_GetTalkedToBooleanFlag(oUthar);
}

void main() {

	object oPC = GetFirstPC();

	if (GetIsObjectValid(oPC) && GetUtharTalked() == FALSE)
		{
			object oUthar = GetObjectByTag("kor35_utharwynn", 0);

			SetYuthuraState1(2);

			AssignCommand(oPC, ClearAllActions());
			AssignCommand(oUthar, ActionStartConversation(oPC, "", FALSE, CONVERSATION_TYPE_CINEMATIC, FALSE));
		}
}
