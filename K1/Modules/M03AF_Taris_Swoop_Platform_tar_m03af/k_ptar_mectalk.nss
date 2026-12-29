#include "k_inc_utility"

void main() {
	AssignCommand(GetFirstPC(), ActionJumpToObject(GetObjectByTag("tar03_wpmechanic", 0), 0));
	DelayCommand(1.0, AssignCommand(GetObjectByTag("tar03_Mechanic", 0), ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "")));
}
