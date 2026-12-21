// Reconstructed combat variant with additional shield and grenade diagnostics.
#include "k_inc_gen_base"

void GN_DetermineCombatRound(object oIntruder = OBJECT_INVALID)
{
    GN_MyPrintString("");
    GN_MyPrintString("GENERIC DEBUG *************** START DETERMINE COMBAT ROUND " + GN_ReturnDebugName(OBJECT_SELF));

    GN_SetLastRoundData();
    int nPartyAI = GetPartyAIStyle(); //Determines how the party should react to intruders
    int nNPC_AI = GetNPCAIStyle(OBJECT_SELF); //Determines how the individual should react in combat
    GN_MyPrintString("GENERIC DEBUG *************** AI STYLE = " + GN_ReturnAIStyle());
    if(!GN_GetSpawnInCondition(SW_FLAG_COMMONER_BEHAVIOR)
    && !GN_GetSpawnInCondition(SW_FLAG_SPECTATOR_STATE)
    && !GN_GetSpawnInCondition(SW_FLAG_AI_OFF)
    //MODIFIED by Preston Watamaniuk on March 27
    //Put this back in to cancel Determine Combat when user actions are present.
    && !GetUserActionsPending())
    {
        if(GetPartyMemberByIndex(0) != OBJECT_SELF && !GetPlayerRestrictMode())
        {
            if((IsObjectPartyMember(OBJECT_SELF) && !GetPlayerRestrictMode()) || !IsObjectPartyMember(OBJECT_SELF))
            {
                if(nNPC_AI == NPC_AISTYLE_MELEE_ATTACK)
                {
                    if(GetIsObjectValid(oIntruder))
                    {
                        ClearAllActions();
                        ActionAttack(oIntruder);
                        return;
                    }
                    else
                    {
                        object oDefault = GetNearestCreature(CREATURE_TYPE_REPUTATION, REPUTATION_TYPE_ENEMY);
                        if(GetIsObjectValid(oDefault))
                        {
                            ClearAllActions();
                            ActionAttack(oDefault);
                            return;
                        }
                    }
                    return;
                }
                //Always try and run a force field at the beginning of combat.
                if(GN_ActivateForceField() == TRUE)
                {
                    GN_MyPrintString("GENERIC DEBUG *************** Terminating AI from Shields");
                    return;
                }
                //Always try to use Force Resistance at the beginning of combat.
                if(GN_ActivateResistances() == TRUE){return;}

                //P.W. (June 9) - Malak AI put into the generics
                if(GN_GetSpawnInCondition(SW_FLAG_MALAK_AI_ON) == TRUE)
                {
                    if(GN_RunMalakAIRoutine() == TRUE){return;}
                }

                //If the boss flag is set then the creature will run the boss AI first.
                if(GN_GetSpawnInCondition(SW_FLAG_BOSS_AI) == TRUE)
                {
                    if(GN_RunBossAIRoutine(oIntruder) == TRUE){return;}
                }

                if(nNPC_AI == NPC_AISTYLE_DEFAULT_ATTACK)
                {
                     //ACTIVE
                     if(GN_RunDefaultAIRoutine(oIntruder) == TRUE)
                     {
                        return;
                     }
                }
                else if(nNPC_AI == NPC_AISTYLE_GRENADE_THROWER)
                {
                     //ACTIVE
                     if(GN_RunGrenadeAIRoutine(oIntruder) == TRUE){return;}
                }
                else if(nNPC_AI == NPC_AISTYLE_JEDI_SUPPORT)
                {
                     //ACTIVE
                     if(GN_RunJediSupportAIRoutine(oIntruder) == TRUE){return;}
                }
            }
        }
    }
    if(GN_DoPostDCRChecks())
    {
        GN_MyPrintString("GENERIC DEBUG *************** DETERMINE COMBAT ROUND END");
    }
    GN_MyPrintString("GENERIC DEBUG *************** WARNING DETERMINE COMBAT ROUND FAILURE");
}

//::///////////////////////////////////////////////
//:: Grenade AI
//:: Copyright (c) 2001 Bioware Corp.
//:://////////////////////////////////////////////
/*
    Trys to use a grenades on targets not surrounded
    by enemies
*/
//:://////////////////////////////////////////////
//:: Created By: Preston Watamaniuk
//:: Created On: Jan 17, 2003
//:://////////////////////////////////////////////

int GN_RunGrenadeAIRoutine(object oIntruder = OBJECT_INVALID)
{
    if(IsObjectPartyMember(OBJECT_SELF) || d100() > 50)
    {
        int nDroid = FALSE;
        talent tUse;
        object oTarget = GN_FindGrenadeTarget();

        if(GetRacialType(oTarget) == RACIAL_TYPE_DROID)
        {
            nDroid = TRUE;
        }

        tUse = GN_GetGrenadeTalent(nDroid);

        if(GetIsObjectValid(oTarget) && GetIsTalentValid(tUse) && GetCreatureHasTalent(tUse))
        {
            GN_MyPrintString("GENERIC DEBUG *************** Clear 1400");
            ClearAllActions();
            ActionUseTalentOnObject(tUse, oTarget);
            return TRUE;
        }
        GN_MyPrintString("GENERIC DEBUG *************** Grenade AI Failure");
        return GN_RunDefaultAIRoutine(oIntruder);
    }
    GN_MyPrintString("GENERIC DEBUG *************** Grenade AI Fall Through");
    return GN_RunDefaultAIRoutine(oIntruder);
}

//::///////////////////////////////////////////////
//:: Shield Activation
//:: Copyright (c) 2001 Bioware Corp.
//:://////////////////////////////////////////////
/*
    Organic Shields are 99 to 107
    Droid shields are 110 to 115

    Scans through all of the shield talents to
    see if the target has a shield to use. If the
    shield is used then the person will never use
    another one. Party members will never use this
    function.
*/
//:://////////////////////////////////////////////
//:: Created By: Preston Watamaniuk
//:: Created On: Jan 31, 2003
//:://////////////////////////////////////////////
int GN_ActivateForceField()
{
    GN_MyPrintString("GENERIC DEBUG *************** Starting Forcefield Search");
    GN_MyPrintString("GENERIC DEBUG *************** Shield Boolean (" + GN_ITS(SW_FLAG_SHIELD_USED) + ") = " + GN_ITS(GN_GetSpawnInCondition(SW_FLAG_SHIELD_USED)));
    if(GN_GetSpawnInCondition(SW_FLAG_SHIELD_USED) == FALSE && !IsObjectPartyMember(OBJECT_SELF))
    {
        int nCnt, nStop;
        int bValid = FALSE;
        talent tShield;
        if(GetRacialType(OBJECT_SELF) == RACIAL_TYPE_DROID)
        {
            nCnt = 110;
            nStop = 115;
        }
        else
        {
            nCnt = 99;
            nStop = 107;
        }

        while(bValid == FALSE && nCnt <= nStop)
        {
            tShield = TalentSpell(nCnt);
            if(GetCreatureHasTalent(tShield))
            {
                bValid = TRUE;
            }
            else
            {
                nCnt++;
            }
        }

        if(GetCreatureHasTalent(tShield))
        {
            GN_MyPrintString("GENERIC DEBUG *************** Clear 1700");
            ClearAllActions();
            ActionUseTalentOnObject(tShield, OBJECT_SELF);
            GN_SetSpawnInCondition(SW_FLAG_SHIELD_USED);
            return TRUE;
        }
        else
        {
            GN_MyPrintString("GENERIC DEBUG *************** Forcefield Search Fallthrough");
            GN_SetSpawnInCondition(SW_FLAG_SHIELD_USED);
            return FALSE;
        }
    }
    GN_MyPrintString("GENERIC DEBUG *************** Forcefield Search Fallthrough");
    return FALSE;
}
