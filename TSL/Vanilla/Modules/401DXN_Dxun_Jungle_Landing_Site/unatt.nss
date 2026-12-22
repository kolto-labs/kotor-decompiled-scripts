void main()
{
	object oAtton = GetObjectByTag("Atton");
	ActionUnequipItem(GetItemInSlot(INVENTORY_SLOT_RIGHTWEAPON, oAtton));
	ActionUnequipItem(GetItemInSlot(INVENTORY_SLOT_LEFTWEAPON, oAtton));
}
