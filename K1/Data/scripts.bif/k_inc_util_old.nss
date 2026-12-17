// Reconstructed utility variant with 21 globals and active item cost diagnostics.
// Plot Flag Constants.
int SW_PLOT_BOOLEAN_01 = 0;
int SW_PLOT_BOOLEAN_02 = 1;
int SW_PLOT_BOOLEAN_03 = 2;
int SW_PLOT_BOOLEAN_04 = 3;
int SW_PLOT_BOOLEAN_05 = 4;
int SW_PLOT_BOOLEAN_06 = 5;
int SW_PLOT_BOOLEAN_07 = 6;
int SW_PLOT_BOOLEAN_08 = 7;
int SW_PLOT_BOOLEAN_09 = 8;
int SW_PLOT_BOOLEAN_10 = 9;
int SW_PLOT_HAS_TALKED_TO = 10;
int SW_PLOT_COMPUTER_OPEN_DOORS = 11;
int SW_PLOT_COMPUTER_USE_GAS = 12;
int SW_PLOT_COMPUTER_DEACTIVATE_TURRETS = 13;
int SW_PLOT_COMPUTER_DEACTIVATE_DROIDS = 14;
int SW_PLOT_COMPUTER_MODIFY_DROID = 15;
int SW_PLOT_REPAIR_WEAPONS = 16;
int SW_PLOT_REPAIR_TARGETING_COMPUTER = 17;
int SW_PLOT_REPAIR_SHIELDS = 18;
int SW_PLOT_REPAIR_ACTIVATE_PATROL_ROUTE = 19;

// UserDefined events
int HOSTILE_RETREAT = 1100;

int UT_GetPlotBooleanFlag(object oTarget, int nIndex);
void UT_SetPlotBooleanFlag(object oTarget, int nIndex, int nState);
int UT_GetTalkedToBooleanFlag(object oTarget);
void UT_SetTalkedToBooleanFlag(object oTarget, int nState = TRUE);
int UT_DeterminesItemCost(int nDC, int nSkill);
void UT_RemoveComputerSpikes(int nNumber);
void UT_RemoveRepairParts(int nNumber);
int UT_ReturnSpikePartAmount(int nSkill);
void UT_MakeNeutral(string sObjectTag);
void UT_MakeInsane(string sObjectTag);
void UT_StunDroids(string sObjectTag);
void UT_StartCombat(object oObject);
void UT_GasRoom(string sWayTag, float fDistance, int bIndiscriminant = TRUE);
void UT_OverloadConduit(string sObjectTag, float fDistance, int bIndiscriminant = TRUE);
void UT_ActionPauseConversation(float fDelay);

int UT_GetPlotBooleanFlag(object oTarget, int nIndex)
{
    int nPlotBoolean;
    if(nIndex >= 0 && nIndex <= 19 && GetIsObjectValid(oTarget))
    {
        nPlotBoolean = GetLocalBoolean(oTarget, nIndex);
        if(nPlotBoolean > 0)
        {
            return TRUE;
        }
    }
    return FALSE;
}

void UT_SetPlotBooleanFlag(object oTarget, int nIndex, int nState)
{
    int nLevel = GetHitDice(GetFirstPC());
    if(nState == TRUE)
    {
        if(nIndex == SW_PLOT_COMPUTER_OPEN_DOORS ||
           nIndex == SW_PLOT_REPAIR_WEAPONS ||
           nIndex == SW_PLOT_REPAIR_TARGETING_COMPUTER ||
           nIndex == SW_PLOT_REPAIR_SHIELDS)
        {
            GiveXPToCreature(GetFirstPC(), nLevel * 15);
        }
        else if(nIndex == SW_PLOT_COMPUTER_USE_GAS || nIndex == SW_PLOT_REPAIR_ACTIVATE_PATROL_ROUTE || nIndex == SW_PLOT_COMPUTER_MODIFY_DROID)
        {
            GiveXPToCreature(GetFirstPC(), nLevel * 20);
        }
        else if(nIndex == SW_PLOT_COMPUTER_DEACTIVATE_TURRETS ||
                nIndex == SW_PLOT_COMPUTER_DEACTIVATE_DROIDS)
        {
            GiveXPToCreature(GetFirstPC(), nLevel * 10);
        }
    }
    if(nIndex >= 0 && nIndex <= 19 && GetIsObjectValid(oTarget))
    {
        if(nState == TRUE || nState == FALSE)
        {
            SetLocalBoolean(oTarget, nIndex, nState);
        }
    }
}

int UT_GetTalkedToBooleanFlag(object oTarget)
{
    int nPlotFlag;
    if(GetIsObjectValid(oTarget))
    {
        nPlotFlag = GetLocalBoolean(oTarget, SW_PLOT_HAS_TALKED_TO);
        if(nPlotFlag > 0)
        {
            return TRUE;
        }
    }
    return FALSE;
}

void UT_SetTalkedToBooleanFlag(object oTarget, int nState = TRUE)
{
    if(GetIsObjectValid(oTarget))
    {
        if(nState == TRUE || nState == FALSE)
        {
            SetLocalBoolean(oTarget, SW_PLOT_HAS_TALKED_TO, nState);
        }
    }
}

int UT_DeterminesItemCost(int nDC, int nSkill)
{
        AurPostString("DC " + IntToString(nDC), 5, 5, 3.0);
    float fModSkill =  IntToFloat(GetSkillRank(nSkill, GetPartyMemberByIndex(0)));
        AurPostString("Skill Total " + IntToString(GetSkillRank(nSkill, GetPartyMemberByIndex(0))), 5, 6, 3.0);
    int nUse;
    fModSkill = fModSkill/4.0;
    nUse = nDC - FloatToInt(fModSkill);
        AurPostString("nUse Raw " + IntToString(nUse), 5, 7, 3.0);
    if(nUse < 1)
    {
        //MODIFIED by Preston Watamaniuk, March 19
        //Put in a check so that those PC with a very high skill
        //could have a cost of 0 for doing computer work
        if(nUse <= -3)
        {
            nUse = 0;
        }
        else
        {
            nUse = 1;
        }
    }
        AurPostString("nUse Final " + IntToString(nUse), 5, 8, 3.0);
    return nUse;
}

void UT_RemoveComputerSpikes(int nNumber)
{
    object oItem = GetItemPossessedBy(GetFirstPC(), "K_COMPUTER_SPIKE");
    if(GetIsObjectValid(oItem))
    {
        int nStackSize = GetItemStackSize(oItem);
        if(nNumber < nStackSize)
        {
            nNumber = nStackSize - nNumber;
            SetItemStackSize(oItem, nNumber);
        }
        else if(nNumber > nStackSize || nNumber == nStackSize)
        {
            DestroyObject(oItem);
        }
    }
}

void UT_RemoveRepairParts(int nNumber)
{
    object oItem = GetItemPossessedBy(GetFirstPC(), "K_REPAIR_PART");
    if(GetIsObjectValid(oItem))
    {
        int nStackSize = GetItemStackSize(oItem);
        if(nNumber < nStackSize)
        {
            nNumber = nStackSize - nNumber;
            SetItemStackSize(oItem, nNumber);
        }
        else if(nNumber > nStackSize || nNumber == nStackSize)
        {
            DestroyObject(oItem);
        }
    }
}

int UT_ReturnSpikePartAmount(int nSkill)
{
    string sItem;
    int nCount = 0;
    if(nSkill == SKILL_COMPUTER_USE)
    {
        sItem = "K_COMPUTER_SPIKE";
    }
    else if(nSkill == SKILL_REPAIR)
    {
        sItem = "K_REPAIR_PART";
    }
    object oItem = GetItemPossessedBy(GetFirstPC(), sItem);
    if(GetIsObjectValid(oItem))
    {
        nCount = GetNumStackedItems(oItem);
    }
    return nCount;
}

void UT_MakeNeutral(string sObjectTag)
{
    effect eStun = EffectDroidStun();
    int nCount = 1;
    object oDroid = GetNearestObjectByTag(sObjectTag);
    while(GetIsObjectValid(oDroid))
    {
        ApplyEffectToObject(DURATION_TYPE_PERMANENT, eStun, oDroid);
        nCount++;
        oDroid = GetNearestObjectByTag(sObjectTag, OBJECT_SELF, nCount);
    }
}

void UT_MakeInsane(string sObjectTag)
{
    int nCount = 1;
    object oDroid = GetNearestObjectByTag(sObjectTag);
    while(GetIsObjectValid(oDroid))
    {
        ChangeToStandardFaction(oDroid, STANDARD_FACTION_INSANE);
        UT_StartCombat(oDroid);

        nCount++;
        oDroid = GetNearestObjectByTag(sObjectTag, OBJECT_SELF, nCount);
    }
}

void UT_StunDroids(string sObjectTag)
{
    effect eStun = EffectDroidStun();
    int nCount = 1;
    object oDroid = GetNearestObjectByTag(sObjectTag);
    while(GetIsObjectValid(oDroid))
    {
        ApplyEffectToObject(DURATION_TYPE_PERMANENT, eStun, oDroid);
        nCount++;
        oDroid = GetNearestObjectByTag(sObjectTag, OBJECT_SELF, nCount);
    }
}

void UT_StartCombat(object oObject)
{
    AssignCommand(oObject, ActionAttack(GetNearestCreature(CREATURE_TYPE_REPUTATION, REPUTATION_TYPE_ENEMY, oObject, 1, CREATURE_TYPE_PERCEPTION, PERCEPTION_SEEN)));
}

void UT_GasRoom(string sWayTag, float fDistance, int bIndiscriminant = TRUE)
{
    object oWay = GetWaypointByTag(sWayTag);
    object oPC = GetFirstPC();
    if(GetIsObjectValid(oWay))
    {
        effect eVFX = EffectVisualEffect(3006);
        ApplyEffectAtLocation(DURATION_TYPE_INSTANT, eVFX, GetLocation(oWay));
        object oTarget = GetNearestCreature(CREATURE_TYPE_RACIAL_TYPE, RACIAL_TYPE_HUMAN, oWay, 1);
        int nCount = 1;
        while(GetIsObjectValid(oTarget) && GetDistanceBetween(oTarget, oWay) <= fDistance)
        {
            float fDelay = 3.0 + (IntToFloat(d10())/10.0);
            float fDelay2 = fDelay + 1.0 + (IntToFloat(d20())/10.0);

            if((GetIsFriend(oTarget, oPC) || GetIsNeutral(oTarget, oPC)) && bIndiscriminant == FALSE)
            {
                DelayCommand(fDelay, ApplyEffectToObject(DURATION_TYPE_TEMPORARY, EffectChoke(), oTarget, 3.0));
                DelayCommand(fDelay2, ApplyEffectToObject(DURATION_TYPE_PERMANENT, EffectPoison(POISON_ABILITY_SCORE_VIRULENT),oTarget));
            }
            else if(GetIsEnemy(oTarget, oPC) || bIndiscriminant == TRUE)
            {
                DelayCommand(fDelay, ApplyEffectToObject(DURATION_TYPE_TEMPORARY, EffectChoke(), oTarget, 10.0));
                DelayCommand(fDelay2, ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectDeath(), oTarget));
            }
            nCount++;
            oTarget = GetNearestCreature(CREATURE_TYPE_RACIAL_TYPE, RACIAL_TYPE_HUMAN, oWay, nCount);
        }
    }
}

void UT_OverloadConduit(string sObjectTag, float fDistance, int bIndiscriminant = TRUE)
{
    object oWay = GetObjectByTag(sObjectTag);
    if(GetIsObjectValid(oWay))
    {
        effect eFNF = EffectVisualEffect(VFX_FNF_GRENADE_ION);
        effect eVFXHit = EffectVisualEffect(1021);
        effect eVFXBeam = EffectBeam(VFX_BEAM_LIGHTNING_DARK_L, oWay, BODY_NODE_CHEST);
        effect eDam;

        object oTarget = GetNearestObject(OBJECT_TYPE_CREATURE, oWay, 1);
        int nCount = 1;
        int nDam = 1000;
        float fDelay = 0.3;

        AssignCommand(oWay, ActionPlayAnimation(ANIMATION_PLACEABLE_OPEN));

        DelayCommand(0.3, ApplyEffectAtLocation(DURATION_TYPE_INSTANT, eFNF, GetLocation(oWay)));
        while(GetIsObjectValid(oTarget) && GetDistanceBetween(oTarget, oWay) <= fDistance)
        {
            if(bIndiscriminant == TRUE || GetIsEnemy(oTarget, GetFirstPC()))
            {
                eDam = EffectDamage(nDam, DAMAGE_TYPE_ELECTRICAL);
                DelayCommand(fDelay, ApplyEffectToObject(DURATION_TYPE_INSTANT, eDam, oTarget));
                DelayCommand(fDelay, ApplyEffectToObject(DURATION_TYPE_TEMPORARY, eVFXBeam, oTarget, 1.0));
                DelayCommand(fDelay, ApplyEffectToObject(DURATION_TYPE_INSTANT, eVFXHit, oTarget, 1.0));
                fDelay = fDelay + 0.17;
            }
            nCount++;
            oTarget = GetNearestObject(OBJECT_TYPE_CREATURE, oWay, nCount);
        }
        ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_PRO_DROID_KILL), oWay);

    }
}

void UT_ActionPauseConversation(float fDelay)
{
   ActionPauseConversation();
   DelayCommand(fDelay, ActionResumeConversation());
}
