// Reconstructed Tatooine globals and helpers for the combat variant.
#include "k_inc_utility"
#include "k_inc_gen_mid"
// racer constants
int NONE = 0;
int GARM = 1;
int YUKA = 2;
int ZORIIS = 3;

// race time constants
int GARM_TIME = 2600;
int YUKA_TIME = 2470;
int ZORIIS_TIME = 2350;
string RACE_DEFAULT = GetStringByStrRef(32289);

void SetGammoreanGoneGlobal(int bValue)
{
    if (bValue == TRUE || bValue == FALSE)
    {
        SetGlobalBoolean("tat_GammGone", bValue);
    }

    return;
}

void DestroySandpeopleDisguise()
{
    object oPC = GetFirstPC();
    object oParty1 = GetPartyMemberByIndex(0);
    object oParty2 = GetPartyMemberByIndex(1);
    object oParty3 = GetPartyMemberByIndex(2);

    object oArmor = GetItemInSlot(INVENTORY_SLOT_BODY, oParty1);

    if (GetTag(oArmor) == "tat17_sandperdis")
    {
        AssignCommand(oParty1, ClearAllActions());
        AssignCommand(oParty1, ActionUnequipItem(oArmor));
        DestroyObject(oArmor);
        //EquipBasicClothing(oParty1);
    }
    oArmor = GetItemInSlot(INVENTORY_SLOT_BODY, oParty2);
    if (GetTag(oArmor) == "tat17_sandperdis")
    {
        AssignCommand(oParty2, ClearAllActions());
        AssignCommand(oParty2, ActionUnequipItem(oArmor));
        DestroyObject(oArmor);
        //EquipBasicClothing(oParty2);
    }
    oArmor = GetItemInSlot(INVENTORY_SLOT_BODY, oParty3);
    if (GetTag(oArmor) == "tat17_sandperdis")
    {
        AssignCommand(oParty3, ClearAllActions());
        AssignCommand(oParty3, ActionUnequipItem(oArmor));
        DestroyObject(oArmor);
        //EquipBasicClothing(oParty3);
    }

    ActionWait(1.0);

    object oItem = GetFirstItemInInventory(oPC);

    while (GetIsObjectValid(oItem) == TRUE)
    {
        if (GetTag(oItem) == "tat17_sandperdis")
        {
            DestroyObject(oItem);
        }

        oItem = GetNextItemInInventory(oPC);
    }
}
