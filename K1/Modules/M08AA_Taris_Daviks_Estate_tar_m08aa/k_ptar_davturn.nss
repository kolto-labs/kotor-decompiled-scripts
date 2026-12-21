#include "k_inc_utility"
#include "k_inc_tar_estate"

void main() {
	object oRubble = GetNearestObjectByTag("tar08_ceilingfall", GetObjectByTag("tar08_wpcollapse1", 0), 1);
	object oOtherRubble = GetNearestObjectByTag("tar08_ceilingfall", GetObjectByTag("tar08_wpcollapse0", 0), 1);
	AssignCommand(GetObjectByTag("Davik082", 0), SetFacing(GetFacing(GetObjectByTag("tar08_wpdavtour4", 0))));
	AssignCommand(GetObjectByTag("Calo082", 0), SetFacing(GetFacing(GetObjectByTag("tar08_wpspcalo2", 0))));
	FireExplosion(GetNearestObjectByTag("tar08_wpexplosion", oRubble, 1));
	SpawnRubble(oRubble);
}
