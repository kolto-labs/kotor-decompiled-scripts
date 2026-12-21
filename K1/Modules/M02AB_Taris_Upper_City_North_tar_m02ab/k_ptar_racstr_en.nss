#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	object oEntering = GetEnteringObject();
	if (((GetIsPC(oEntering) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF))) && GetGlobalBoolean("tar_upelev"))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		Db_PostString("TRIGGER FIRED", 5, 5, 5.0);
		if (GetIsObjectValid(GetObjectByTag("Brutalized021", 0))) {
			Db_PostString("ITHORIAN GOOD", 5, 6, 5.0);
		}
		SignalEvent(GetObjectByTag("Brutalized021", 0), EventUserDefined(2000));
		UT_NPC_InitConversation(GetTag(OBJECT_SELF), "tar02_ithbrutal", OBJECT_INVALID);
	}
}
