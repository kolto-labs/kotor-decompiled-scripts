#include "k_inc_end"

void main() {
	SetGlobalNumber("END_TRASK_DLG", 17);
	DelayCommand(0.5, AssignCommand(GetTrask(), ActionStartConversation(GetFirstPC(), "end_trask01", 0, 0, 1, "", "", "", "", "", "")));
}
