#include "k_inc_utility"

void main() {
	float float1 = 1.5;
	int int1;
	DelayCommand(float1, UT_GasRoom("comp_gas_0", 5.0, 1));
	DelayCommand(float1, UT_GasRoom("comp_gas_1", 5.0, 1));
	DelayCommand(float1, UT_GasRoom("comp_gas_2", 5.0, 1));
	DelayCommand(float1, UT_GasRoom("comp_gas_3", 5.0, 1));
	DelayCommand(float1, UT_GasRoom("comp_gas_4", 5.0, 1));
	ActionPauseConversation();
	ActionWait(8.0);
	ActionResumeConversation();
}
