#include "k_inc_utility"
#include "k_inc_generic"

void main() {
	object oKas22_katarn_03 = GetObjectByTag("kas22_katarn_03", 0);
	object oKas22_katarn_04 = GetObjectByTag("kas22_katarn_04", 0);
	object oKas22_katarn_05 = GetObjectByTag("kas22_katarn_05", 0);
	AssignCommand(oKas22_katarn_05, ActionPlayAnimation(22, 1.0, 3.0));
}
