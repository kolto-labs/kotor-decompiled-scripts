#include "k_inc_dan"

void main() {
	object oRWeapItem = GetItemInSlot(4, GetFirstPC());
	object object4 = GetItemInSlot(4, GetBastila());
	AssignCommand(GetFirstPC(), ActionUnequipItem(oRWeapItem, 1));
	AssignCommand(GetBastila(), ActionUnequipItem(object4, 1));
	DelayCommand(1.0, DestroyObject(oRWeapItem, 0.0, 0, 0.0));
	DelayCommand(1.0, DestroyObject(object4, 0.0, 0, 0.0));
}
