#include "k_inc_utility"
#include "k_inc_generic"

void main() {
	AssignCommand(GetObjectByTag("jolee", 0), ActionMoveToObject(GetObjectByTag("joleeend", 0), 0, 2.0));
	DelayCommand(0.5, AssignCommand(GetObjectByTag("juhani", 0), ActionMoveToObject(GetObjectByTag("juhaniend", 0), 0, 2.0)));
	UT_ActionPauseConversation(6.0);
	ClearAllActions();
	SetFacingPoint(GetPosition(GetObjectByTag("jolee", 0)));
}
