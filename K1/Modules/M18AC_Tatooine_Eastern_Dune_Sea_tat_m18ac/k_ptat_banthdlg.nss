#include "k_inc_tat"

void main() {
	object oPC = GetFirstPC();
	object oNearest = GetNearestCreature(3, 1, oPC, 1, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF);
	object oItem = GetItemPossessedBy(oPC, "tat20_banthafod");
	int nPattern = GetListenPatternNumber();
	if ((nPattern == (-1))) {
		if (((GetIsObjectValid(oNearest) == 0) && (GetBanthaLuredLocal() == 0))) {
			if ((GetBanthaFollowLocal() == 0)) {
				if ((GetIsObjectValid(oItem) == 1)) {
					BeginConversation("", oPC);
					return;
				}
				else {
					BeginConversation("", OBJECT_SELF);
					return;
				}
			}
		}
		ExecuteScript("k_def_dialbool", OBJECT_SELF, nPattern);
	}
}
