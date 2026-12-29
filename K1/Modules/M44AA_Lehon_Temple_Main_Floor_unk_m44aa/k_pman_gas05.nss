#include "k_inc_utility"

void main() {
	DelayCommand(1.5, UT_GasRoom("gas1", 30.0, 1));
	DelayCommand(1.5, UT_GasRoom("gas1b", 30.0, 1));
	DelayCommand(1.5, UT_GasRoom("gas1c", 30.0, 1));
}
