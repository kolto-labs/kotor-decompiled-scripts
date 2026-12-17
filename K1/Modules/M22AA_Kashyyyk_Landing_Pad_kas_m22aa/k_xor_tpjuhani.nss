#include "k_inc_utility"

void main() {
	object oKas_xor1 = GetObjectByTag("kas_xor1", 0);
	vector vPosition = GetPosition(GetObjectByTag("kas_xor1", 0));
	vector struct4 = Vector((vPosition.x + 1.5), (vPosition.y + 1.5), vPosition.z);
	location location1 = Location(struct4, GetFacing(oKas_xor1));
	UT_TeleportPartyMember(GetObjectByTag("Juhani", 0), location1);
	DelayCommand(0.5, AssignCommand(oKas_xor1, SetFacingPoint(GetPosition(GetObjectByTag("Juhani", 0)))));
}
