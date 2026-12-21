// WARNING : THIS IS A HACKED TOGETHER PIECE OF CRAP
// FOR MAKESHIFT PURPOSES ONLY
// Jason Spykerman, May 1, 2002

#include "nw_i0_spells"

void main()
{
    //Declare major variables
    int nCasterLevel = GetCasterLevel(OBJECT_SELF);
    //Limit caster level
    if (nCasterLevel > 10)
    {
        nCasterLevel = 10;
    }
    int nDamage;
    int nMetaMagic = GetMetaMagicFeat();
    //Set the lightning stream to start at the caster's hands
    effect eLightning = EffectBeam(VFX_BEAM_LIGHTNING, OBJECT_SELF, BODY_NODE_HAND);
    effect eVis  = EffectVisualEffect(VFX_IMP_LIGHTNING_S);
    effect eDamage;
    object oTarget = GetSpellTargetObject();
    location lTarget = GetLocation(oTarget);
    object oNextTarget;
    //Get first target in the lightning area by passing in the location of first target and the casters vector (position)
    oTarget = GetFirstObjectInShape(SHAPE_SPELLCYLINDER, 30.0, lTarget, TRUE, OBJECT_TYPE_CREATURE, GetPosition(OBJECT_SELF));
    while (GetIsObjectValid(oTarget))
    {
       //Exclude the caster from the damage effects
       if (oTarget != OBJECT_SELF)
       {
	if(!GetIsReactionTypeFriendly(oTarget))
	{
               //Fire cast spell at event for the specified target
               SignalEvent(oTarget, EventSpellCastAt(OBJECT_SELF, SPELL_LIGHTNING_BOLT));
               //Make an SR check
               if (!MyResistSpell(OBJECT_SELF, oTarget))
	       {
                    //Roll damage
                    nDamage =  d6(nCasterLevel);
		        //Enter Metamagic conditions
		        if (nMetaMagic == METAMAGIC_MAXIMIZE)
		        {
			         nDamage = 6 * nCasterLevel;//Damage is at max
                    }
		        if (nMetaMagic == METAMAGIC_EMPOWER)
		        {
			         nDamage = nDamage + (nDamage/2); //Damage/Healing is +50%
                    }
                    //Adjust damage based on Reflex Save, Evasion and Improved Evasion
                    nDamage = GetReflexAdjustedDamage(nDamage, oTarget, GetSpellSaveDC(),SAVING_THROW_TYPE_ELECTRICITY);
                    //Set damage effect
                    eDamage = EffectDamage(nDamage, DAMAGE_TYPE_ELECTRICAL);
                    if(nDamage > 0)
                    {
                        //Apply VFX impcat, damage effect and lightning effect
                        ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oTarget);
                        ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oTarget);
                        ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eLightning,oTarget,3.0);
                    }
                }
                //Set the currect target as the holder of the lightning effect
                oNextTarget = oTarget;
                eLightning = EffectBeam(VFX_BEAM_LIGHTNING, oNextTarget, BODY_NODE_CHEST);
            }
        }
        //Get the next object in the lightning cylinder
        oTarget = GetNextObjectInShape(SHAPE_SPELLCYLINDER, 30.0, lTarget, TRUE, OBJECT_TYPE_CREATURE, GetPosition(OBJECT_SELF));
    }
}

