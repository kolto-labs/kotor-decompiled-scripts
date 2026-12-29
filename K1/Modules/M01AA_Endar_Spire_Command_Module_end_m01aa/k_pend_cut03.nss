#include "k_inc_end"

void main() {
	object oEnd_droid03 = GetObjectByTag("end_droid03", 0);
	ChangeToStandardFaction(GetTrask(), 2);
	ChangeToStandardFaction(oEnd_droid03, 4);
	ActionPauseConversation();
	ActionAttack(GetTrask(), 0);
	AurPostString("Okay", 5, 5, 2.0);
}
