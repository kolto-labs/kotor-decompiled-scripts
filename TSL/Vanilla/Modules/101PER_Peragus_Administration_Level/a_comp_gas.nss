#include "k_inc_utility"

void main() {
	float float1 = 1.5;
	int int1;
	DelayCommand(float1, UT_GasRoom("comp_gas_0", 10.0, 1));
	DelayCommand(float1, UT_GasRoom("comp_gas_1", 10.0, 1));
	DelayCommand(float1, UT_GasRoom("comp_gas_2", 10.0, 1));
	DelayCommand(float1, UT_GasRoom("comp_gas_3", 10.0, 1));
	DelayCommand(float1, UT_GasRoom("comp_gas_4", 10.0, 1));
	ActionPauseConversation();
	ActionWait(8.0);
	ActionResumeConversation();
}
