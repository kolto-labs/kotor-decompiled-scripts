#include "k_inc_debug"
#include "k_inc_utility"

// Prototypes
void sub2();

void sub2() {
	int int1;
	object oNPC;
	effect efNext;
	if ((!GetIsObjectValid(GetItemPossessedBy(GetFirstPC(), "lev40_spacesuit")))) {
		return;
	}
	SetGlobalBoolean("LEV_SPACESUIT", (!GetGlobalBoolean("LEV_SPACESUIT")));
	if (GetGlobalBoolean("LEV_SPACESUIT")) {
		int1 = 0;
		while ((int1 < GetPartyMemberCount())) {
			oNPC = GetPartyMemberByIndex(int1);
			Db_PostString("APPLYING DISGUISE", 5, (5 + int1), 5.0);
			ApplyEffectToObject(2, EffectDisguise(181), oNPC, 0.0);
			(int1++);
		}
	}
	else {
		int1 = 0;
		while ((int1 < GetPartyMemberCount())) {
			oNPC = GetPartyMemberByIndex(int1);
			efNext = GetFirstEffect(oNPC);
			while (GetIsEffectValid(efNext)) {
				Db_PostString("TRYING DISGUISE", 5, (5 + int1), 5.0);
				Db_PostString("REMOVING DISGUISE", 5, (5 + int1), 5.0);
				RemoveEffect(oNPC, efNext);
				efNext = GetNextEffect(oNPC);
			}
			(int1++);
		}
	}
}

void main() {
	object oExiting = GetExitingObject();
	if (GetIsPC(oExiting)) {
		Db_PostString("EXITING SPACE", 5, 5, 5.0);
		sub2();
		SetGlobalNumber("LEV_SPACEWALK", 0);
	}
}
