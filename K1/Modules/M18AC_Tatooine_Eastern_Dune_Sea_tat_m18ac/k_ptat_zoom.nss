#include "k_inc_utility"

void main() {
	UT_ActionPauseConversation(4.0);
	DelayCommand(2.0, SetDialogPlaceableCamera(38));
	DelayCommand(1.0, PlaySound("c_kraytdrg_bat1"));
}
