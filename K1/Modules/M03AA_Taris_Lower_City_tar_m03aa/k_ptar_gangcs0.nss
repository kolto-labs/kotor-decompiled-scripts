#include "k_inc_utility"
#include "k_inc_generic"
#include "k_inc_debug"

void DisableGangAI(object oTarget, int nFaction) {
	if ((!GetIsObjectValid(oTarget))) {
		return;
	}
	SetCommandable(1, oTarget);
	AssignCommand(oTarget, ClearAllActions());
	SetLocalBoolean(oTarget, SW_FLAG_AI_OFF, 1);
	Db_PostString(("TURNING AI OFF - " + GetTag(oTarget)), 5, 5, 5.0);
	ChangeToStandardFaction(oTarget, nFaction);
	SetMinOneHP(oTarget, 1);
}

void main() {

	int nIndex;
	object oGangMember;
	nIndex = 0;

	while ((nIndex < 3)) {
		oGangMember = GetObjectByTag(("tar03_bekcs" + IntToString(nIndex)), 0);
		DisableGangAI(oGangMember, STANDARD_FACTION_FRIENDLY_1);
		oGangMember = GetObjectByTag(("tar03_vulkcut" + IntToString(nIndex)), 0);
		if ((!GetIsObjectValid(oGangMember))) {
			Db_PostString("BAD VULKAR", 5, 7, 5.0);
		}
		DisableGangAI(oGangMember, STANDARD_FACTION_FRIENDLY_2);
		(nIndex++);
	}
	AssignCommand(GetObjectByTag("tar03_bekcs2", 0), ActionMoveToObject(GetObjectByTag("tar03_wpbeks", 0), 1, 1.0));
	AssignCommand(GetObjectByTag("tar03_vulkcut2", 0), ActionMoveToObject(GetObjectByTag("tar03_wpvulkars", 0), 1, 1.0));
	ActionPauseConversation();
	ActionWait(8.0);
	ActionResumeConversation();
}
