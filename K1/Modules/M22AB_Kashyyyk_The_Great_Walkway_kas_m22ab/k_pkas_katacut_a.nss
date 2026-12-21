#include "k_inc_utility"
#include "k_inc_generic"

void main() {
	object oKas22_katarn_03 = GetObjectByTag("kas22_katarn_03", 0);
	object oKas22_katarn_04 = GetObjectByTag("kas22_katarn_04", 0);
	object oKas22_katarn_05 = GetObjectByTag("kas22_katarn_05", 0);
	AssignCommand(oKas22_katarn_03, ActionPlayAnimation(107, 1.0, 0.0));
	AssignCommand(oKas22_katarn_05, DelayCommand(1.0, ActionPlayAnimation(107, 1.0, 0.0)));
	AssignCommand(oKas22_katarn_03, DelayCommand(1.2, ActionPlayAnimation(108, 1.0, 0.0)));
	AssignCommand(oKas22_katarn_05, DelayCommand(1.7, ActionPlayAnimation(107, 1.0, 0.0)));
}
