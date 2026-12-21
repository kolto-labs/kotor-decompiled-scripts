// Reconstructed early NPC conversation helpers from the Vulkar lab trigger.
#include "k_inc_util_old"

void UT_RestorePartyToOneHealth()
{
    int nIdx = 0;
    object oParty = GetPartyMemberByIndex(nIdx);
    while (GetIsObjectValid(oParty))
    {
        if(GetCurrentHitPoints(oParty) < 1)
        {
            ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectResurrection(),oParty);
            ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectHeal(1),oParty);
        }
        nIdx++;
        oParty = GetPartyMemberByIndex(nIdx);
    }
}

void UT_NPC_InitConversation(string sNPCTag,string sDlg = "")
{
    object oNPC = GetObjectByTag(sNPCTag);
    object oPC = GetFirstPC();
    UT_RestorePartyToOneHealth();
    // The NPC must exist.
    if (GetIsObjectValid(oNPC) == TRUE)
    {
        if (oPC == GetPartyMemberByIndex(0))
        {
            AssignCommand(oPC, ClearAllActions());
            AssignCommand(oNPC, ClearAllActions());
            CancelCombat(oPC);
            AssignCommand(oNPC, ActionStartConversation(oPC, sDlg, FALSE, CONVERSATION_TYPE_CINEMATIC, TRUE));
        }
        else
        {
            // Fade to black, switch player control to the main character,
            // move the player to the NPC and start conversation.

            SetGlobalFadeOut();
            SetGlobalFadeIn(2.0, 2.0);
            SetPartyLeader(NPC_PLAYER);

            object oParty1 = GetPartyMemberByIndex(1);
            object oParty2 = GetPartyMemberByIndex(2);


            AssignCommand(oPC, ClearAllActions());
            AssignCommand(oNPC, ClearAllActions());
            CancelCombat(oPC);
            AssignCommand(oPC, DelayCommand(1.0, JumpToObject(oNPC, TRUE)));
            AssignCommand(oParty1, DelayCommand(1.5, JumpToObject(oPC, TRUE)));
            AssignCommand(oParty2, DelayCommand(1.5, JumpToObject(oPC, TRUE)));
            AssignCommand(oNPC, DelayCommand(1.2, ActionStartConversation(oPC, sDlg, FALSE, CONVERSATION_TYPE_CINEMATIC, TRUE)));
        }
    }
}
