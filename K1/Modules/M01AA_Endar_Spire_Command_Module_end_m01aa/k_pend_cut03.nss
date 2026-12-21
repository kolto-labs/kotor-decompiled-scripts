#include "k_inc_end"

void main() {
	object oDroid = GetObjectByTag("end_droid03", 0);
	ChangeToStandardFaction(GetTrask(), 2);
	ChangeToStandardFaction(oDroid, 4);
	ActionPauseConversation();
	ActionAttack(GetTrask(), 0);
	AurPostString("Okay", 5, 5, 2.0);
}
