#include "k_inc_utility"

void main() {
	object oPC = GetFirstPC();
	UT_ActionPauseConversation(3.5);
	DelayCommand(0.2, AssignCommand(oPC, PlayAnimation(15, 1.0, 3.0)));
	DelayCommand(3.0, PlaySound("gui_minearm"));
	object oDan_mine_wp = GetObjectByTag("dan_mine_wp", 0);
	vector vPosition = GetPosition(oDan_mine_wp);
	vector struct4 = Vector(vPosition.x, vPosition.y, (vPosition.z + 1.1));
	location location1 = Location(struct4, GetFacing(oDan_mine_wp));
}
