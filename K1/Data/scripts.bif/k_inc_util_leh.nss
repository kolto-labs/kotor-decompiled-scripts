#include "k_inc_util_old"

int UT_IsDarkSidePower(int iSpellID)
{
  if(iSpellID == FORCE_POWER_AFFECT_MIND) return(FALSE);
  if(iSpellID == FORCE_POWER_AFFLICTION) return(TRUE);
  if(iSpellID == FORCE_POWER_CHOKE) return(TRUE);
  if(iSpellID == FORCE_POWER_CURE) return(FALSE);
  if(iSpellID == FORCE_POWER_DEATH_FIELD) return(TRUE);
  if(iSpellID == FORCE_POWER_DOMINATE) return(TRUE);
  if(iSpellID == FORCE_POWER_DRAIN_LIFE) return(TRUE);
  if(iSpellID == FORCE_POWER_DROID_DESTROY) return(FALSE);
  if(iSpellID == FORCE_POWER_DROID_DISABLE) return(FALSE);
  if(iSpellID == FORCE_POWER_DROID_STUN) return(FALSE);
  if(iSpellID == FORCE_POWER_FEAR) return(TRUE);
  if(iSpellID == FORCE_POWER_FORCE_ARMOR) return(FALSE);
  if(iSpellID == FORCE_POWER_FORCE_AURA) return(FALSE);
  if(iSpellID == FORCE_POWER_FORCE_BREACH) return(FALSE);
  if(iSpellID == FORCE_POWER_FORCE_IMMUNITY) return(FALSE);
  if(iSpellID == FORCE_POWER_FORCE_JUMP) return(FALSE);
  if(iSpellID == FORCE_POWER_FORCE_JUMP_ADVANCED) return(FALSE);
  if(iSpellID == FORCE_POWER_FORCE_MIND) return(TRUE);
  if(iSpellID == FORCE_POWER_FORCE_PUSH) return(FALSE);
  if(iSpellID == FORCE_POWER_FORCE_SHIELD) return(FALSE);
  if(iSpellID == FORCE_POWER_FORCE_STORM) return(TRUE);
  if(iSpellID == FORCE_POWER_FORCE_WAVE) return(FALSE);
  if(iSpellID == FORCE_POWER_FORCE_WHIRLWIND) return(FALSE);
  if(iSpellID == FORCE_POWER_HOLD) return(FALSE);
  if(iSpellID == FORCE_POWER_HORROR) return(TRUE);
  if(iSpellID == FORCE_POWER_INSANITY) return(TRUE);
  if(iSpellID == FORCE_POWER_KILL) return(TRUE);
  if(iSpellID == FORCE_POWER_KNIGHT_SPEED) return(FALSE);
  if(iSpellID == FORCE_POWER_LIGHT_SABER_THROW) return(FALSE);
  if(iSpellID == FORCE_POWER_LIGHT_SABER_THROW_ADVANCED) return(FALSE);
  if(iSpellID == FORCE_POWER_LIGHTNING) return(TRUE);
  if(iSpellID == FORCE_POWER_MASTER_CONTROL) return(FALSE);
  if(iSpellID == FORCE_POWER_MASTER_SENSE) return(FALSE);
  if(iSpellID == FORCE_POWER_MIND_MASTERY) return(FALSE);
  if(iSpellID == FORCE_POWER_PLAGUE) return(FALSE);
  if(iSpellID == FORCE_POWER_REGENERATION) return(FALSE);
  if(iSpellID == FORCE_POWER_REGNERATION_ADVANCED) return(FALSE);
  if(iSpellID == FORCE_POWER_RESIST_COLD_HEAT_ENERGY) return(FALSE);
  if(iSpellID == FORCE_POWER_RESIST_FORCE) return(FALSE);
  if(iSpellID == FORCE_POWER_RESIST_POISON_DISEASE_SONIC) return(FALSE);
  if(iSpellID == FORCE_POWER_SHOCK) return(TRUE);
  if(iSpellID == FORCE_POWER_SLEEP) return(FALSE);
  if(iSpellID == FORCE_POWER_SLOW) return(FALSE);
  if(iSpellID == FORCE_POWER_SPEED_BURST) return(FALSE);
  if(iSpellID == FORCE_POWER_SPEED_MASTERY) return(FALSE);
  if(iSpellID == FORCE_POWER_STUN) return(FALSE);
  if(iSpellID == FORCE_POWER_SUPRESS_FORCE) return(FALSE);
  if(iSpellID == FORCE_POWER_WOUND) return(TRUE);

  return(FALSE);
}

void Db_PostString(string sString, int x, int y, float fShow)
{
    AurPostString(sString, x, y, fShow);
}
