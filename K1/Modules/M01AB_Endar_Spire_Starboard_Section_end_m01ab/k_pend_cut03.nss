#include "k_inc_end"

void main() {
	object oEnd_droid03 = GetObjectByTag("end_droid03", 0);
	ChangeToStandardFaction(oEnd_droid03, 1);
	ChangeToStandardFaction(GetTrask(), 2);
	AssignCommand(oEnd_droid03, ActionAttack(GetTrask(), 0));
}
