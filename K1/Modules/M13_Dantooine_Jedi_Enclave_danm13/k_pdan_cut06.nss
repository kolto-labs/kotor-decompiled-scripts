#include "k_inc_dan_train"

void main() {
	object oPC = GetFirstPC();
	object oBastila = GetBastila();
	object oPCSword = CreateItemOnObject("dan13_practice", oPC, 1);
	object oBastilaSword = CreateItemOnObject("dan13_practice", oBastila, 1);
	AssignCommand(oPC, ActionEquipItem(oPCSword, INVENTORY_SLOT_RIGHTWEAPON, TRUE));
	AssignCommand(oBastila, ActionEquipItem(oBastilaSword, INVENTORY_SLOT_RIGHTWEAPON, TRUE));
}
