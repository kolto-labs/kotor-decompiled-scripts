#include "k_inc_utility"
#include "k_inc_generic"
#include "k_inc_debug"

void main() {
	object oLev40_talker = GetObjectByTag("lev40_talker", 0);
	object oLev40_blastdoorf = GetObjectByTag("lev40_blastdoorf", 0);
	object oDarthmalak400 = GetObjectByTag("darthmalak400", 0);
	if (UT_GetTalkedToBooleanFlag(OBJECT_SELF)) {
		return;
	}
	UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
	SetLocked(oLev40_blastdoorf, 1);
	if ((GetCurrentHitPoints(GetFirstPC()) > 120)) {
	}
	if ((GetCurrentHitPoints(oDarthmalak400) < ((GetMaxHitPoints(oDarthmalak400) / 3) * 2))) {
		ApplyEffectToObject(0, EffectHeal((((GetMaxHitPoints(oDarthmalak400) / 3) * 2) - GetCurrentHitPoints(oDarthmalak400))), oDarthmalak400, 0.0);
	}
	UT_SetPlotBooleanFlag(oDarthmalak400, SW_PLOT_BOOLEAN_03, 1);
	if (GetIsObjectValid(oLev40_talker)) {
		Db_PostString("START TALKING", 5, 5, 5.0);
		DelayCommand(0.2, AssignCommand(oLev40_talker, ActionStartConversation(oLev40_talker, "lev40_malak2", 0, 0, 0, "", "", "", "", "", "")));
	}
	else {
		Db_PostString("TALK FAILED", 5, 5, 5.0);
	}
}
