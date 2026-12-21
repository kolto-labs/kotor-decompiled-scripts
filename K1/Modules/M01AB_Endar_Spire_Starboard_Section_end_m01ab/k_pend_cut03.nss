#include "k_inc_end"

void main() {
	object oDroid = GetObjectByTag("end_droid03", 0);
	ChangeToStandardFaction(oDroid, 1);
	ChangeToStandardFaction(GetTrask(), 2);
	AssignCommand(oDroid, ActionAttack(GetTrask(), 0));
}
