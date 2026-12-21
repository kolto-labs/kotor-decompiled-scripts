#include "k_inc_utility"
#include "k_inc_generic"

void main() {
	DelayCommand(2.0, AssignCommand(GetObjectByTag("mission", 0), ActionStartConversation(GetFirstPC(), "unk41_mission", 0, 0, 1, "", "", "", "", "", "")));
	DestroyObject(OBJECT_SELF, 0.0, 0, 0.0);
}
