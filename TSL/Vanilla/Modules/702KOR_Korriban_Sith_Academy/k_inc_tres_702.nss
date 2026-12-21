#include "k_inc_q_crystal"
#include "k_inc_treasure"

// This revision initializes the same 43 globals twice.
int SW_PLOT_BOOLEAN_01_Early = 0;
int SW_PLOT_BOOLEAN_02_Early = 1;
int SW_PLOT_BOOLEAN_03_Early = 2;
int SW_PLOT_BOOLEAN_04_Early = 3;
int SW_PLOT_BOOLEAN_05_Early = 4;
int SW_PLOT_BOOLEAN_06_Early = 5;
int SW_PLOT_BOOLEAN_07_Early = 6;
int SW_PLOT_BOOLEAN_08_Early = 7;
int SW_PLOT_BOOLEAN_09_Early = 8;
int SW_PLOT_BOOLEAN_10_Early = 9;
int SW_PLOT_HAS_TALKED_TO_Early = 10;
int SW_PLOT_COMPUTER_OPEN_DOORS_Early = 11;
int SW_PLOT_COMPUTER_USE_GAS_Early = 12;
int SW_PLOT_COMPUTER_DEACTIVATE_TURRETS_Early = 13;
int SW_PLOT_COMPUTER_DEACTIVATE_DROIDS_Early = 14;
int SW_PLOT_COMPUTER_MODIFY_DROID_Early = 15;
int SW_PLOT_REPAIR_WEAPONS_Early = 16;
int SW_PLOT_REPAIR_TARGETING_COMPUTER_Early = 17;
int SW_PLOT_REPAIR_SHIELDS_Early = 18;
int SW_PLOT_REPAIR_ACTIVATE_PATROL_ROUTE_Early = 19;
int HOSTILE_RETREAT_Early = 1100;
int SW_CONSTANT_DARK_HIT_HIGH_Early = -6;
int SW_CONSTANT_DARK_HIT_MEDIUM_Early = -5;
int SW_CONSTANT_DARK_HIT_LOW_Early = -4;
int SW_CONSTANT_LIGHT_HIT_LOW_Early = -2;
int SW_CONSTANT_LIGHT_HIT_MEDIUM_Early = -1;
int SW_CONSTANT_LIGHT_HIT_HIGH_Early = 0;
int SWTR_DEBUG_Early = TRUE;
int SWTR_TABLE_CIVILIAN_CONTAINER_Early = 1;
int SWTR_TABLE_MILITARY_CONTAINER_LOW_Early = 2;
int SWTR_TABLE_MILITARY_CONTAINER_MID_Early = 3;
int SWTR_TABLE_MILITARY_CONTAINER_HIGH_Early = 4;
int SWTR_TABLE_CORPSE_CONTAINER_LOW_Early = 5;
int SWTR_TABLE_CORPSE_CONTAINER_MID_Early = 6;
int SWTR_TABLE_CORPSE_CONTAINER_HIGH_Early = 7;
int SWTR_TABLE_SHADOWLANDS_CONTAINER_LOW_Early = 8;
int SWTR_TABLE_SHADOWLANDS_CONTAINER_MID_Early = 9;
int SWTR_TABLE_SHADOWLANDS_CONTAINER_HIGH_Early = 10;
int SWTR_TABLE_DROID_CONTAINER_LOW_Early = 11;
int SWTR_TABLE_DROID_CONTAINER_MID_Early = 12;
int SWTR_TABLE_DROID_CONTAINER_HIGH_Early = 13;
int SWTR_TABLE_RAKATAN_CONTAINER_Early = 14;
int SWTR_TABLE_SANDPERSON_CONTAINER_Early = 15;

// generates the base item tag; allows item tags to be descriptive instead of just numbers
string GetItemPrefix (int nItemType)

{
switch (nItemType)
{
        case 111: return("w_blaste_");
        case 121: return("w_brifle_");
        case 131: return("w_melee_");
        // lightsabers are left out of random treasure
        case 141: return("g_w_lghtsbr");
        case 142: return("g_w_shortsbr");
        case 143: return("g_w_dblsbr0");
        case 211: return("u_r_targ_");
        case 212: return("u_r_firi_");
        case 213: return("u_r_powe_");
        case 221: return("u_m_grip_");
        case 222: return("u_m_edge_");
        case 223: return("u_m_cell_");
        case 231: return("u_a_over_");
        case 232: return("u_a_unde_");
        case 241: return("u_l_emit_");
        case 242: return("u_l_lens_");
        case 243: return("u_l_cell_");
        case 244: return("u_l_crys_");
        case 245: return("u_l_colo_");
        case 311: return("a_belt_");
        case 321: return("a_gloves_");
        case 331: return("a_helmet_");
        case 341: return("e_imp1_");
        case 342: return("e_imp2_");
        case 343: return("e_imp3_");
        case 344: return("e_imp4_");
        case 411: return("a_heavy_");
        case 421: return("a_medium_");
        case 431: return("a_light_");
        case 441: return("a_robe_");
        case 511: return("d_tool_");
        case 521: return("d_interface_");
        case 531: return("d_armor_");
        case 541: return("d_shield_");
        case 551: return("d_device_");

}
return("");
}

string GetSaberColor(string sItemLevel) {
    int nRoll = Random(100) + 1;
    if (nRoll <= 50) {
        sItemLevel = "0" + IntToString(Random(4) + 1);
    }
    else if (nRoll > 50 && nRoll <= 80) {
        switch (Random(3)) {
            case 0: sItemLevel = "08"; break;
            case 1: sItemLevel = "10"; break;
            case 2: sItemLevel = "05"; break;
        }
    }
    else {
        switch (Random(3)) {
            case 0: sItemLevel = "11"; break;
            case 1: sItemLevel = "09"; break;
            case 2: sItemLevel = "07"; break;
        }
    }
    return sItemLevel;
}

string GetCrystalColor(string sItemLevel) {
    int nRoll = Random(100) + 1;
    if (nRoll <= 50) {
        sItemLevel = "0" + IntToString(Random(4) + 1);
    }
    else if (nRoll > 50 && nRoll <= 80) {
        switch (Random(3)) {
            case 0: sItemLevel = "08"; break;
            case 1: sItemLevel = "06"; break;
            case 2: sItemLevel = "05"; break;
        }
    }
    else {
        switch (Random(3)) {
            case 0: sItemLevel = "10"; break;
            case 1: sItemLevel = "09"; break;
            case 2: sItemLevel = "07"; break;
        }
    }
    return sItemLevel;
}

// returns the tag of the item found.  the first part of the string is the base
// item, the second is the item's power level.
string GetTreasureSpecific (int nItemLevel, int nItemType = 0)
{
    int nItemRandom = 0;
    int nRoll;
    int nPCLevel = GetGlobalNumber("G_PC_LEVEL");
    string sItemLevel = IntToString(nItemLevel);
    string sTemplate = "";

    if(nItemLevel < 10) sItemLevel = "0" + sItemLevel;

    if(nItemType == 0)
        //no item class was specified, so we generate item class randomly
        {
    //prevent player from finding armor on Peragus (supposed to be undressed at beginning).
        if(nPCLevel < 4) nRoll = Random(3)+1;
        else
               nRoll = Random(4)+1;

        // equipment is more common than upgrades.
        if(nRoll == 2 && Random(100) < 50) nRoll = 3;
        sTemplate = GetTreasureSpecific(nItemLevel, nRoll*100);
        }
        else
            {
            if((nItemType % 100) == 0)
            // item class is known, but sub-class isn't, so we generate it randomly
            {
                switch (nItemType / 100)
                {
                    // lightsabers left out
                    case 1: {nItemRandom = 3; break;}
                    // lightsaber upgrades left out if item level < 6 or player level < 10
                    case 2: {if(nItemLevel < 6 ||
                                nPCLevel < 10)
                                nItemRandom = 3;
                                else nItemRandom = 4;
                                break;}
                    case 3: {nItemRandom = 4; break;}
                    case 4: {nItemRandom = 4; break;}
                    case 5: {nItemRandom = 5; break;}
                }
                nRoll = Random(nItemRandom) + 1;
                sTemplate = GetTreasureSpecific(nItemLevel, nItemType + 10*nRoll);
            }
            else
                if((nItemType % 10) == 0)
                // item class and sub-class known; generate the base item tag
                    {
                        switch (nItemType / 10)

                        {
                // lightsabers use a different curve
                            case 14: {nItemRandom = 3;
                                      break;}
                            case 21: {nItemRandom = 3;
                                      break;}
                            case 22: {nItemRandom = 3;
                                      break;}
                            case 23: {nItemRandom = 2;
                                      break;}
                            case 24: {nItemRandom = 5;
                                      break;}
                            case 34: {nItemRandom =
                                            GetAbilityModifier(ABILITY_CONSTITUTION, GetFirstPC())+Random(2);
                                      if(nItemRandom > 4) nItemRandom = 4;
                                      break;}
                        }
                        nRoll = (Random(nItemRandom) + 1);
                        sTemplate = GetTreasureSpecific(nItemLevel, nItemType + nRoll);
                     }
                        else
                        {
                            switch (nItemType)
                            {
                                case 141:
                                      sItemLevel = GetSaberColor(sItemLevel);
                                      break;
                                case 142:
                                      sItemLevel = GetSaberColor(sItemLevel);
                                      break;
                                case 143:
                                      sItemLevel = GetSaberColor(sItemLevel);
                                      break;
                                case 211:
                                      nItemLevel = nItemLevel / 2;
                                      if(nItemLevel<1) nItemLevel = 1;
                                      sItemLevel = IntToString(nItemLevel);
                                      if(nItemLevel < 10) sItemLevel = "0" + sItemLevel;
                                      break;
                                case 212:
                                      nItemLevel = nItemLevel / 2;
                                      if(nItemLevel<1) nItemLevel = 1;
                                      sItemLevel = IntToString(nItemLevel);
                                      if(nItemLevel < 10) sItemLevel = "0" + sItemLevel;
                                      break;
                                case 213:
                                      nItemLevel = nItemLevel / 2;
                                      if(nItemLevel<1) nItemLevel = 1;
                                      sItemLevel = IntToString(nItemLevel);
                                      if(nItemLevel < 10) sItemLevel = "0" + sItemLevel;
                                      break;
                                case 221:
                                      nItemLevel = nItemLevel / 2;
                                      if(nItemLevel<1) nItemLevel = 1;
                                      sItemLevel = IntToString(nItemLevel);
                                      if(nItemLevel < 10) sItemLevel = "0" + sItemLevel;
                                      break;
                                case 222:
                                      nItemLevel = nItemLevel / 2;
                                      if(nItemLevel<1) nItemLevel = 1;
                                      sItemLevel = IntToString(nItemLevel);
                                      if(nItemLevel < 10) sItemLevel = "0" + sItemLevel;
                                      break;
                                case 223:
                                      nItemLevel = nItemLevel / 2;
                                      if(nItemLevel<1) nItemLevel = 1;
                                      sItemLevel = IntToString(nItemLevel);
                                      if(nItemLevel < 10) sItemLevel = "0" + sItemLevel;
                                      break;
                                // lightsaber lenses, emitters, and energy cells use a different curve
                                case 241:
                                      nItemLevel = (nItemLevel-5) / 2;
                                      if(nItemLevel<1) nItemLevel = 1;
                                      sItemLevel = IntToString(nItemLevel);
                                      if(nItemLevel < 10) sItemLevel = "0" + sItemLevel;
                                      break;
                                case 242:
                                      nItemLevel = (nItemLevel-5) / 2;
                                      if(nItemLevel<1) nItemLevel = 1;
                                      sItemLevel = IntToString(nItemLevel);
                                      if(nItemLevel < 10) sItemLevel = "0" + sItemLevel;
                                      break;
                                case 243:
                                      nItemLevel = (nItemLevel-5) / 2;
                                      if(nItemLevel<1) nItemLevel = 1;
                                      sItemLevel = IntToString(nItemLevel);
                                      if(nItemLevel < 10) sItemLevel = "0" + sItemLevel;
                                      break;
                                case 244:
                                      nItemLevel = nItemLevel - 5;
                                      if(nItemLevel<1) nItemLevel = 1;
                                      sItemLevel = IntToString(nItemLevel);
                                      if(nItemLevel < 10) sItemLevel = "0" + sItemLevel;
                                      break;
                                case 245:
                                      sItemLevel = GetCrystalColor(sItemLevel);
                                      break;
                                case 321:
                                      if(nItemLevel<1) nItemLevel = 1;
                                      if(nItemLevel == 3) nItemLevel = 2;
                                      sItemLevel = IntToString(nItemLevel);
                                      if(nItemLevel < 10) sItemLevel = "0" + sItemLevel;
                                      break;
                                case 341:
                                      nItemLevel = nItemLevel / 3;
                                      if(nItemLevel<1) nItemLevel = 1;
                                      sItemLevel = IntToString(nItemLevel);
                                      if(nItemLevel < 10) sItemLevel = "0" + sItemLevel;
                                      break;
                                case 342:
                                      nItemLevel = nItemLevel / 3;
                                      if(nItemLevel<1) nItemLevel = 1;
                                      sItemLevel = IntToString(nItemLevel);
                                      if(nItemLevel < 10) sItemLevel = "0" + sItemLevel;
                                      break;
                                case 343:
                                      nItemLevel = nItemLevel / 3;
                                      if(nItemLevel<1) nItemLevel = 1;
                                      sItemLevel = IntToString(nItemLevel);
                                      if(nItemLevel < 10) sItemLevel = "0" + sItemLevel;
                                      break;
                                case 344:
                                      nItemLevel = nItemLevel / 3;
                                      if(nItemLevel<1) nItemLevel = 1;
                                      sItemLevel = IntToString(nItemLevel);
                                      if(nItemLevel < 10) sItemLevel = "0" + sItemLevel;
                                      break;

                                // except for robes, armor uses a different level curve
                                // since there are fewer items per class
                                case 411:
                                {
                                    nItemLevel = nItemLevel / 2;
                                    if(nItemLevel < 1) nItemLevel = 1;
                                    sItemLevel = IntToString(nItemLevel);
                                    if(nItemLevel < 10) sItemLevel = "0" + sItemLevel;
                                    break;
                                }
                                case 421:
                                {
                                    nItemLevel = nItemLevel / 2;
                                    if(nItemLevel < 1) nItemLevel = 1;
                                    sItemLevel = IntToString(nItemLevel);
                                    if(nItemLevel < 10) sItemLevel = "0" + sItemLevel;
                                    break;
                                }
                                case 431:
                                {
                                    nItemLevel = nItemLevel / 2;
                                    if(nItemLevel < 1) nItemLevel = 1;
                                    sItemLevel = IntToString(nItemLevel);
                                    if(nItemLevel < 10) sItemLevel = "0" + sItemLevel;
                                    break;
                                }
                                case 441:
                                {
                                    nItemLevel = nItemLevel;
                                    if(nItemLevel < 2) nItemLevel = 2;
                                    sItemLevel = IntToString(nItemLevel);
                                    if(nItemLevel < 10) sItemLevel = "0" + sItemLevel;
                                    break;
                                }
                                case 511:
                                {
                                      nItemLevel = nItemLevel / 2;
                                      if(nItemLevel<1) nItemLevel = 1;
                                      sItemLevel = IntToString(nItemLevel);
                                      if(nItemLevel < 10) sItemLevel = "0" + sItemLevel;
                                      break;
                                }
                                case 521:
                                {
                                      nItemLevel = nItemLevel / 2;
                                      if(nItemLevel<1) nItemLevel = 1;
                                      sItemLevel = IntToString(nItemLevel);
                                      if(nItemLevel < 10) sItemLevel = "0" + sItemLevel;
                                      break;
                                }
                                case 531:
                                {
                                      nItemLevel = nItemLevel / 2;
                                      if(nItemLevel<1) nItemLevel = 1;
                                      sItemLevel = IntToString(nItemLevel);
                                      if(nItemLevel < 10) sItemLevel = "0" + sItemLevel;
                                      break;
                                }
                                case 541:
                                {
                                      nItemLevel = nItemLevel / 3;
                                      if(nItemLevel<1) nItemLevel = 1;
                      // only six types of shields; adding some variety if item level is high
                      if(nItemLevel>6) nItemLevel = nItemLevel - 4;
                                      sItemLevel = IntToString(nItemLevel);
                                      if(nItemLevel < 10) sItemLevel = "0" + sItemLevel;
                                      break;
                                }
                                case 551:
                                {
                                      nItemLevel = nItemLevel / 2;
                                      if(nItemLevel<1) nItemLevel = 1;
                                      sItemLevel = IntToString(nItemLevel);
                                      if(nItemLevel < 10) sItemLevel = "0" + sItemLevel;
                                      break;
                                }
                            }
                            sTemplate = GetItemPrefix(nItemType) + sItemLevel;
                        }
             }
        return sTemplate;

}
