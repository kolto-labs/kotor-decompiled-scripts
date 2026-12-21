// Earlier combat checks retained in the Telos dojo.
#include "k_inc_ai_old"

talent GN_TelosGetComboMove(int nBoss = FALSE);
void GN_TelosDetermineCombatRound(object oIntruder);
int GN_TelosRunBossAIRoutine(object oIntruder);
int GN_TelosRunDefaultAIRoutine(object oIntruder);
int GN_TelosRunDefaultPuppetAIRoutine(object oIntruder);
int GN_TelosRunGrenadeAIRoutine(object oIntruder);
int GN_TelosRunHealerAIRoutine( object oIntruder );
int GN_TelosRunJediSupportAIRoutine(object oIntruder);
int GN_TelosRunRangedSupportAIRoutine(object oIntruder);

talent GN_TelosGetComboMove(int nBoss = FALSE)
{
	int nRand;
	int nCombo;
	talent tUse;
	int nNPC_AI = GetNPCAIStyle(OBJECT_SELF); //Determines how the individual should react in combat
	GN_MyPrintString("GENERIC DEBUG *************** Starting GetComboMove");

	// FAK - OEI 3/4/04
	// enemy droids with utitlies and no blasters, always use them
	object oItem =   GetItemInSlot(INVENTORY_SLOT_RIGHTWEAPON);

	if ( (GetLevelByClass(CLASS_TYPE_COMBATDROID) > 0 ||
					GetLevelByClass(CLASS_TYPE_EXPERTDROID) > 0)
		  && !GN_CheckNPCIsInParty(OBJECT_SELF)
		  && !GetIsObjectValid(oItem)
		)
	{
		object oItem1 = GetItemInSlot(INVENTORY_SLOT_LEFTARM);
		object oItem2 = GetItemInSlot(INVENTORY_SLOT_RIGHTARM);
		int    bValid = 1;

		int iCooldown = GetLocalNumber(OBJECT_SELF, SW_NUMBER_COOLDOWN);
		int iCooldownThresh = GetLocalNumber(OBJECT_SELF, SW_NUMBER_COOLDOWN_FIRE);
		if (iCooldownThresh <= 0 || iCooldownThresh >= 10)
		{
			iCooldownThresh = 6;
		}
		if (GetIsObjectValid(oItem1))
		{
			nCombo = SW_COMBO_DROID_UTILITIES;
		}
		else if (GetIsObjectValid(oItem2))
		{
			nCombo = SW_COMBO_DROID_UTILITIES_2;
		}
		else
		{
			bValid = 0;
		}
		iCooldown = iCooldown + 1;
		SetLocalNumber(OBJECT_SELF, SW_NUMBER_COOLDOWN, iCooldown);
		// The earlier script evaluates the flag before testing it again.
		bValid;
		if (bValid && iCooldown >= iCooldownThresh)
		{
			SetLocalNumber(OBJECT_SELF, SW_NUMBER_COMBO_INDEX, 3);
			SetLocalNumber(OBJECT_SELF, SW_NUMBER_COMBO_ROUTINE, nCombo);
			SetLocalNumber(OBJECT_SELF, SW_NUMBER_COOLDOWN, 0);

			return GN_GetNextTalentInCombo(nCombo);
		}
		else
		{
			SetLocalNumber(OBJECT_SELF, SW_NUMBER_COMBO_INDEX, 0);
			SetLocalNumber(OBJECT_SELF, SW_NUMBER_COMBO_ROUTINE, SW_COMBO_INVALID);
		}
	}

	//Is the last combo done?
	if(tPR.nLastComboIndex == 4 || tPR.nLastComboIndex == 0)
	{
		//If so then set the local numbers controlling the combo to 0;
		SetLocalNumber(OBJECT_SELF, SW_NUMBER_COMBO_INDEX, 0);
		SetLocalNumber(OBJECT_SELF, SW_NUMBER_COMBO_ROUTINE, 0);
		nRand = d6();
		if(nRand > 0)//This nRand check is place here in case we need to limit combo use later
		{
			//If a Jedi use the jedi routines.
			if(GetLevelByClass(CLASS_TYPE_JEDICONSULAR) > 0 ||
			   GetLevelByClass(CLASS_TYPE_JEDIGUARDIAN) > 0 ||
			   GetLevelByClass(CLASS_TYPE_JEDISENTINEL) > 0 ||
			   GetLevelByClass(CLASS_TYPE_JEDIWEAPONMASTER) > 0 ||  // DJS-OEI 8/19/2004
			   GetLevelByClass(CLASS_TYPE_JEDIMASTER) > 0 ||
			   GetLevelByClass(CLASS_TYPE_JEDIWATCHMAN) > 0 ||
			   GetLevelByClass(CLASS_TYPE_SITHMARAUDER) > 0 ||
			   GetLevelByClass(CLASS_TYPE_SITHLORD) > 0 ||
			   GetLevelByClass(CLASS_TYPE_SITHASSASSIN) > 0 )
			{
				nCombo = GN_GetStandardJediCombo(nBoss);

				GN_MyPrintString("GENERIC DEBUG *************** Starting Jedi Combo " + GN_FetchComboString(nCombo));

				SetLocalNumber(OBJECT_SELF, SW_NUMBER_COMBO_INDEX, 1);
				SetLocalNumber(OBJECT_SELF, SW_NUMBER_COMBO_ROUTINE, nCombo);

				return GN_GetNextTalentInCombo(nCombo);
			}
			//If a Droid use these routines
			else if(GetLevelByClass(CLASS_TYPE_COMBATDROID) > 0 ||
					GetLevelByClass(CLASS_TYPE_EXPERTDROID) > 0)
			{
				nCombo = GN_GetStandardDroidCombo(nBoss);
				GN_MyPrintString("GENERIC DEBUG *************** Starting Droid Combo " + GN_FetchComboString(nCombo));
				SetLocalNumber(OBJECT_SELF, SW_NUMBER_COMBO_INDEX, 1);
				SetLocalNumber(OBJECT_SELF, SW_NUMBER_COMBO_ROUTINE, nCombo);

				return GN_GetNextTalentInCombo(nCombo);
			}
			//All others.
			else
			{
				nCombo = GN_GetStandardNPCCombo(nBoss);
				GN_MyPrintString("GENERIC DEBUG *************** Starting NPC Combo " + GN_FetchComboString(nCombo));
				SetLocalNumber(OBJECT_SELF, SW_NUMBER_COMBO_INDEX, 1);
				SetLocalNumber(OBJECT_SELF, SW_NUMBER_COMBO_ROUTINE, nCombo);

				return GN_GetNextTalentInCombo(nCombo);
			}
		}
		else//returning an invalid Talent here will mean action attack.
		{
			return tUse;
		}
	}
	else//if(tPR.nTalentSuccessCode > 0)
	{
		//If the PC is already in a combo then continue that combo
		GN_MyPrintString("GENERIC DEBUG *************** Continuing Combo " + GN_FetchComboString(tPR.nCurrentCombo));
		return GN_GetNextTalentInCombo(tPR.nCurrentCombo);
	}
	return tUse;
}

void GN_TelosDetermineCombatRound(object oIntruder) {
	GN_MyPrintString("");
	GN_MyPrintString(("GENERIC DEBUG *************** START DETERMINE COMBAT ROUND " + GN_ReturnDebugName(OBJECT_SELF)));
	if ((IsObjectPartyMember(OBJECT_SELF) && GetCombatActionsPending(OBJECT_SELF))) {
		return;
	}
	GN_SetLastRoundData();
	{
		int nStyle = GetPartyAIStyle();
		int nNPCStyle = GetNPCAIStyle(OBJECT_SELF);
		GN_MyPrintString(("GENERIC DEBUG *************** AI STYLE = " + GN_ReturnAIStyle(OBJECT_SELF)));
		if (((((!GN_GetSpawnInCondition(SW_FLAG_COMMONER_BEHAVIOR)) && (!GN_GetSpawnInCondition(SW_FLAG_SPECTATOR_STATE))) && (!GN_GetSpawnInCondition(SW_FLAG_AI_OFF))) && (!GetUserActionsPending()))) {
			if (((GetPartyMemberByIndex(0) != OBJECT_SELF) && (!GetPlayerRestrictMode(OBJECT_SELF)))) {
				if (((IsObjectPartyMember(OBJECT_SELF) && (!GetPlayerRestrictMode(OBJECT_SELF))) || (!IsObjectPartyMember(OBJECT_SELF)))) {
					if ((nNPCStyle == 2)) {
						if (GetIsObjectValid(oIntruder)) {
							ClearAllActions();
							ActionAttack(oIntruder, 0);
							return;
						}
						else {
							object oNearest = GetNearestCreature(3, 1, OBJECT_SELF, 1, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF);
							if (GetIsObjectValid(oNearest)) {
								ClearAllActions();
								ActionAttack(oNearest, 0);
								return;
							}
						}
						return;
					}
					if ((GN_ActivateForceField() == 1)) {
						GN_MyPrintString("GENERIC DEBUG *************** Terminating AI from Shields");
						return;
					}
					if ((GN_ActivateResistances() == 1)) {
						return;
					}
					if ((GN_GetSpawnInCondition(SW_FLAG_MALAK_AI_ON) == 1)) {
						if ((GN_OldRunMalakAIRoutine() == 1)) {
							return;
						}
					}
					if ((GN_GetSpawnInCondition(SW_FLAG_BOSS_AI) == 1)) {
						if ((GN_TelosRunBossAIRoutine(oIntruder) == 1)) {
							return;
						}
					}
					if ((nNPCStyle == 6)) {
						GN_TelosRunHealerAIRoutine(oIntruder);
						return;
					}
					if ((nNPCStyle == 7)) {
						if (GN_RunSkirmishAIRoutine(oIntruder)) {
							return;
						}
					}
					if (((nNPCStyle == 0) || (nNPCStyle == 7))) {
						if ((GN_TelosRunDefaultAIRoutine(oIntruder) == 1)) {
							return;
						}
					}
					else {
						if ((nNPCStyle == 4)) {
							if ((GN_TelosRunGrenadeAIRoutine(oIntruder) == 1)) {
								return;
							}
						}
						else {
							if ((nNPCStyle == 5)) {
								if ((GN_CheckRangeFromLeader(10.0) == 1)) {
									return;
								}
								if ((GN_TelosRunJediSupportAIRoutine(oIntruder) == 1)) {
									return;
								}
							}
							else {
								if ((nNPCStyle == 8)) {
									if ((GN_RunTurtleAIRoutine(oIntruder) == 1)) {
										return;
									}
								}
								else {
									if ((nNPCStyle == 9)) {
										if ((GN_TelosRunDefaultAIRoutine(oIntruder) == 1)) {
											return;
										}
									}
									else {
										if ((nNPCStyle == 10)) {
											if ((GN_CheckRangeFromLeader(5.0) == 1)) {
												return;
											}
											GN_TelosRunDefaultAIRoutine(oIntruder);
											return;
										}
										else {
											if ((nNPCStyle == 11)) {
												if ((GN_CheckRangeFromLeader(10.0) == 1)) {
													return;
												}
												GN_TelosRunRangedSupportAIRoutine(oIntruder);
												return;
											}
											else {
												if ((nNPCStyle == 12)) {
													GN_TelosRunRangedSupportAIRoutine(oIntruder);
													return;
												}
												else {
													if ((nNPCStyle == 13)) {
														if (GN_IsJedi(OBJECT_SELF)) {
															GN_TelosRunJediSupportAIRoutine(oIntruder);
														}
														else {
															GN_TelosRunGrenadeAIRoutine(oIntruder);
														}
														return;
													}
													else {
														if ((nNPCStyle == 14)) {
															if ((GN_CheckRangeFromOwner(2.0) == 1)) {
																return;
															}
															GN_TelosRunDefaultPuppetAIRoutine(oIntruder);
															return;
														}
														else {
															if ((nNPCStyle == 15)) {
																if ((GN_RunMonsterPowersAIRoutine(oIntruder) == 1)) {
																	return;
																}
																else {
																	GN_TelosRunDefaultAIRoutine(oIntruder);
																}
															}
															else {
																if ((GN_TelosRunDefaultAIRoutine(oIntruder) == 1)) {
																	return;
																}
															}
														}
													}
												}
											}
										}
									}
								}
							}
						}
					}
				}
			}
		}
		if (GN_DoPostDCRChecks()) {
			GN_MyPrintString("GENERIC DEBUG *************** DETERMINE COMBAT ROUND END");
		}
		GN_MyPrintString("GENERIC DEBUG *************** WARNING DETERMINE COMBAT ROUND FAILURE");
	}
}

int GN_TelosRunBossAIRoutine(object oIntruder)
{
	GN_MyPrintString("GENERIC DEBUG *************** Boss AI Start");

	object oTarget = GN_CheckIfInjured();
	if(GetIsObjectValid(oTarget))
	{
		if(GN_TalentMasterRoutine(GEN_TALENT_HEALING, oTarget)) {return TRUE;}
	}
	if(GN_EquipAppropriateWeapon())
	{
	   GN_MyPrintString("GENERIC DEBUG *************** Switching Weapons");
	}

	if(GN_RunBossGrenadeAI() == TRUE) {return TRUE;}
	else if(GN_RunBossAOEPowerRoutine() == TRUE) {return TRUE;}
	else if(GN_RunBossTargetedRoutine() ==  TRUE) {return TRUE;}

	GN_MyPrintString("GENERIC DEBUG *************** Boss AI: Fall Through");
	return GN_TelosRunDefaultAIRoutine(OBJECT_INVALID);
}

int GN_TelosRunDefaultAIRoutine(object oIntruder) {
	object oTarget;
	object oClose = OBJECT_INVALID;
	int nTalentCode;
	talent tUse;
	int nMoving = 0;
	oTarget = GN_CheckIfPoisoned();
	if (GetIsObjectValid(oTarget)) {
		if (GN_TalentMasterRoutine(GEN_TALENT_REMOVE_POISON, oTarget)) {
			return 1;
		}
	}
	oTarget = GN_CheckIfInjured();
	if (GetIsObjectValid(oTarget)) {
		if (GN_TalentMasterRoutine(GEN_TALENT_HEALING, oTarget)) {
			return 1;
		}
	}
	tUse = GN_TelosGetComboMove(0);
	int nFriend = GetLocalBoolean(OBJECT_SELF, SW_FLAG_TARGET_FRIEND);
	if ((nFriend == 1)) {
		if ((GetNPCAIStyle(OBJECT_SELF) == 5)) {
			oTarget = GetPartyMemberByIndex(0);
		}
		else {
			oTarget = OBJECT_SELF;
		}
	}
	else {
		oTarget = tPR.oLastTarget;
		if ((GetNPCAIStyle(OBJECT_SELF) == 10)) {
			object oLeader = GetPartyLeader();
			int nWeaponType = 0;
			object oWeap = GetItemInSlot(4, OBJECT_SELF);
			if (GetIsObjectValid(oWeap)) {
				nWeaponType = GN_GetWeaponTypeFromBaseItem(GetBaseItemType(oWeap));
			}
			if ((nWeaponType == 2)) {
				if (GetIsInCombat(oLeader, 1)) {
					oClose = GetAttackTarget(oLeader);
				}
				else {
					oClose = OBJECT_INVALID;
				}
			}
			else {
				oClose = GetNearestCreature(3, 1, oLeader, 1, 7, 7, 0xFFFFFFFF, 0xFFFFFFFF);
				if ((GetIsObjectValid(oClose) && (GetDistanceToObject(oClose) > 5.0))) {
					oClose = OBJECT_INVALID;
					oIntruder = OBJECT_INVALID;
				}
			}
		}
		else {
			oClose = GetNearestCreature(3, 1, OBJECT_SELF, 1, 7, 7, 0xFFFFFFFF, 0xFFFFFFFF);
		}
		GN_MyPrintString("GENERIC DEBUG *************** Default AI Debug Start *************************");
		GN_MyPrintString(("GENERIC DEBUG *************** Intruder    = " + GN_ReturnDebugName(oIntruder)));
		GN_MyPrintString(("GENERIC DEBUG *************** Last Target = " + GN_ReturnDebugName(oTarget)));
		GN_MyPrintString(("GENERIC DEBUG *************** Closest     = " + GN_ReturnDebugName(oClose)));
		if ((((IsObjectPartyMember(OBJECT_SELF) && GetIsObjectValid(oTarget)) && (!GetIsDead(oTarget))) && GetObjectSeen(oTarget, OBJECT_SELF))) {
			oTarget = oTarget;
		}
		else {
			if ((GetIsObjectValid(oIntruder) && GetObjectSeen(oIntruder, OBJECT_SELF))) {
				GN_MyPrintString("GENERIC DEBUG *************** Intruder becomes Target");
				oTarget = oIntruder;
			}
			else {
				if ((GetIsObjectValid(oClose) && GetObjectSeen(oClose, OBJECT_SELF))) {
					if (((((!GetIsObjectValid(oTarget)) || (!GetIsEnemy(oTarget, OBJECT_SELF))) || GetIsDead(oTarget)) || (GetCurrentHitPoints(oTarget) < GetCurrentHitPoints(oClose)))) {
						GN_MyPrintString("GENERIC DEBUG *************** Closest becomes Target");
						oTarget = oClose;
					}
				}
				else {
					if (((GetRacialType(OBJECT_SELF) == 5) && (!IsObjectPartyMember(OBJECT_SELF)))) {
						if ((!GetIsObjectValid(oClose))) {
							oClose = GetNearestCreature(3, 1, OBJECT_SELF, 1, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF);
						}
						if (GetIsObjectValid(oClose)) {
							if (IsStealthed(oClose)) {
								oClose = OBJECT_INVALID;
							}
						}
						if (GetIsObjectValid(oClose)) {
							float fDistance = GetDistanceToObject2D(oClose);
							string sDistance = FloatToString(fDistance, 18, 9);
							vector vTargetPos = GetPosition(oClose);
							int nLocal = GetLocalNumber(OBJECT_SELF, 9);
							string sLocal = IntToString(nLocal);
							if ((GetLocalNumber(OBJECT_SELF, 9) > 2)) {
								int nAction = GetCurrentAction(OBJECT_SELF);
								location newLoc = Location(vTargetPos, GetFacing(OBJECT_SELF));
								ActionMoveToLocation(newLoc, 1);
								oClose = OBJECT_INVALID;
								oTarget = OBJECT_INVALID;
							}
							else {
								vector vNewPos = GetRandomDestination(OBJECT_SELF, 10);
								int nCount = 0;
								while ((nCount < 20)) {
									if (HasLineOfSight(vNewPos, vTargetPos, OBJECT_INVALID, OBJECT_INVALID)) {
										break;
									}
									vNewPos = GetRandomDestination(OBJECT_SELF, 20);
									(++nCount);
								}
								if ((nCount < 20)) {
									string sCount = IntToString(nCount);
									int nActionID = GetCurrentAction(OBJECT_SELF);
									if ((nActionID != 0)) {
										location newLoc = Location(vNewPos, GetFacing(OBJECT_SELF));
										ActionMoveToLocation(newLoc, 1);
										SetLocalNumber(OBJECT_SELF, 9, (GetLocalNumber(OBJECT_SELF, 9) + 1));
									}
								}
								oClose = OBJECT_INVALID;
								oTarget = OBJECT_INVALID;
							}
						}
					}
				}
			}
		}
	}
	if (GetIsObjectValid(oTarget)) {
		SetLocalNumber(OBJECT_SELF, 9, 0);
	}
	if ((GetRacialType(OBJECT_SELF) == 5)) {
		tUse = GN_CheckDroidUtilityUsage(oTarget, tUse);
	}
	tUse = GN_CheckThrowLightSaberUsage(oTarget, tUse);
	tUse = GN_CheckNonDroidForcePower(oTarget, tUse);
	GN_MyPrintString("GENERIC DEBUG *************** Default AI Debug End ***************************");
	GN_MyPrintString(((("GENERIC DEBUG *************** Target = " + GN_ReturnDebugName(oTarget)) + " is Enemy: ") + IntToString(GetIsEnemy(oTarget, OBJECT_SELF))));
	if (GetIsObjectValid(oTarget)) {
		GN_MyPrintString("GENERIC DEBUG *************** Clear 1300");
		ClearAllActions();
		if (GN_EquipAppropriateWeapon()) {
			GN_MyPrintString("GENERIC DEBUG *************** Switching Weapons");
		}
		if ((GetIsTalentValid(tUse) && GetIsEnemy(oTarget, OBJECT_SELF))) {
			GN_MyPrintString("GENERIC DEBUG *************** Using Talent on Target");
			ActionUseTalentOnObject(tUse, oTarget);
			return 1;
		}
		else {
			if (GetIsEnemy(oTarget, OBJECT_SELF)) {
				GN_MyPrintString("GENERIC DEBUG *************** Action Attack by Default");
				ActionAttack(oTarget, 0);
				return 1;
			}
		}
	}
	GN_MyPrintString("GENERIC DEBUG *************** Default AI has failed to do an action");
	return 0;
}

int GN_TelosRunDefaultPuppetAIRoutine(object oIntruder)
{
	//AurPostString( "Default Puppet AI", 20, 20, 2.0f );
	//If we're not a party puppet, just run default AI routines
	if ( !GetIsPuppet(OBJECT_SELF) )
	{
		GN_TelosRunDefaultAIRoutine(oIntruder);
		return 0;
	}

	//If the owner is disabled, don't do anything
	object oOwner = GetPUPOwner(OBJECT_SELF);

	if ( !GetIsObjectValid(oOwner) )
	{
		return 0;//This is a major error
	}

	if ( GetCurrentHitPoints(oOwner) < 1 )
	{
		//Owner is disabled, so shut down
		//AurPostString( "Owner is down.", 20, 22, 2.0f );
		ClearAllActions();
		return 0;
	}
	else
	{
		//AurPostString( "Owner has HP: " + IntToString(GetCurrentHitPoints(oOwner)), 20, 21, 2.0f);
	}

	//First priority is to heal any droids in the party that are in need
	//of healing.
	//This var is used to determine which droid
	//in the party to heal, if any.
	object oHealDroid = OBJECT_INVALID;

	int nThreshold = GetLocalNumber(OBJECT_SELF, SW_NUMBER_HEALERAI_THRESHOLD);
	int nRand = Random(200) % 2;
	if ( nThreshold > 0  && nRand == 1)
	{
		//Check to see if any of the party member droids are damaged.
		//AurPostString( "Checking need to heal.", 20, 20, 4.0f );
		int i = 0;
		for (i = 0; i < 3; ++i )
		{
			object oMember = GetPartyMemberByIndex(i);
			if ( GetIsObjectValid(oMember) )
			{
				if ( GetRacialType(oMember) == RACIAL_TYPE_DROID )
				{
					int nCurrentHP = GetCurrentHitPoints(oMember);
					int nMaxHP = GetMaxHitPoints(oMember);

					int nPercentage = (nCurrentHP * 100) / nMaxHP;

					if ( nPercentage < nThreshold && nCurrentHP > 0 )
					{
						AurPostString( "Found wounded droid in party:" + IntToString(nPercentage) + "/" + IntToString( nThreshold ), 20, 21, 4.0f );
						//Make sure they're within 10 meters.
						//TODO: Enable this check once we're confident in the rest.

						if ( GetDistanceToObject2D(oMember) <= 10.0f )
						{
						   // AurPostString( "Setting ohealdroid to:" + GetTag(oMember),20,24,4.0f );
							oHealDroid = oMember;
							//break;
						}
					}
				}
			}
		}

		//AurPostString( "Damaged droid is: " + GetTag(oHealDroid), 20, 25, 4.0f );
		if ( GetIsObjectValid(oHealDroid) )
		{
			ClearAllActions();
			//AurPostString( "Attempting to heal.", 20, 22, 4.0f );
			//If we get here, then we have a valid droid in the party that
			//is in need of healing. Go ahead and take care of it.
			int nHealAmount = GetLocalNumber(OBJECT_SELF, SW_NUMBER_HEALERAI_PERCENTAGE);
			if ( nHealAmount < 1 )
			{
				nHealAmount = 10;
			}

			//Face the right direction
			SetFacingPoint(GetPosition(oHealDroid));

			int nCurrentHP = GetCurrentHitPoints(oHealDroid);
			int nMaxHP = GetMaxHitPoints(oHealDroid);

			//Don't heal over 100% health.
			if ( (nMaxHP - nCurrentHP ) < nHealAmount )
			{
				nHealAmount = nMaxHP - nCurrentHP;
			}

			effect eHeal = EffectHeal( nHealAmount );
			ApplyEffectToObject( DURATION_TYPE_INSTANT, eHeal, oHealDroid);

			effect eBeam = EffectBeam( VFX_BEAM_STUN_RAY, OBJECT_SELF, BODY_NODE_HAND);

			ApplyEffectToObject( DURATION_TYPE_TEMPORARY, eBeam, oHealDroid, 1.0f );

			effect eHealField = EffectVisualEffect( 1048 );

			ApplyEffectToObject( DURATION_TYPE_TEMPORARY, eHealField, oHealDroid, 3.0f );

			//Jump out now as this was our action for this round.
			return 0;
		}
	}

	//If owner is in combat, attack his target by default
	if ( !GetIsInCombat(oOwner) )
	{
		return 0;//Don't do any attacks if the owner isn't in combat.
	}

	object oTarget = GetLastHostileTarget(oOwner);

	if ( GetIsObjectValid( oTarget ) && GetObjectSeen(oTarget,OBJECT_SELF))
	{
		//AurPostString( "Ordering an attack.", 20, 23, 2.0f );
		//We have a valid target. Go ahead and attack it too.
		ActionAttack(oTarget);
	}

	return 0;
}

int GN_TelosRunGrenadeAIRoutine(object oIntruder)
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
		return GN_TelosRunDefaultAIRoutine(oIntruder);
	}
	GN_MyPrintString("GENERIC DEBUG *************** Grenade AI Fall Through");
	return GN_TelosRunDefaultAIRoutine(oIntruder);
}

int GN_TelosRunHealerAIRoutine( object oIntruder )
{
	//First we need to see if we're already actively
	//trying to find someone to heal.
	object oOldTarget = GetHealTarget( OBJECT_SELF );

	if ( GetIsObjectValid( oOldTarget ) && !(GetIsDead( oOldTarget) ) ) {
		//The old target is still valid, let's see if
		//we're close enough to heal them.
		//AurPostString( "We have a heal target", 10, 10, 10.0f );
		float distance = GetDistanceToObject( oOldTarget );
		if ( distance < 3.5 ) { //We're now close enough to heal
			HealerAIDoHeal( oOldTarget );
			//Clear our old target so we don't heal them again
			SetHealTarget( OBJECT_SELF, OBJECT_INVALID );
			if ( GetIsInCombat() )
				DelayCommand( 3.0, GN_TelosDetermineCombatRound( oIntruder ) );
		} else {
			//See if we're still moving
			//AurPostString( "Check if we are still moving", 10, 10, 10.0f );
			int nActionID = GetCurrentAction(OBJECT_SELF);
			if ( nActionID != ACTION_MOVETOPOINT ) {
				//Requeue a move action to get us moving again
				//AurPostString( "Requeue Moving to New Target", 10, 10, 10.0f );
				ActionMoveToObject( oOldTarget, TRUE, 3.0f );
				if ( GetIsInCombat() )
					DelayCommand( 3.0, GN_TelosDetermineCombatRound( oIntruder ) );
			}
		}
		return 0;
	} else {
		//AurPostString( "Target is dead or invalid, so clear.", 10, 10, 10.0f);
		SetHealTarget( OBJECT_SELF, OBJECT_INVALID );
	}

	//If we get this far, then we do not have a current heal target to
	//focus on.
	//Search through every creature within a 20m radius
	//If they are friendly to this creature, and
	//have HP less than 50%, move over to them and heal
	//them.
	//AurPostString( "We don't have a target yet", 10, 10, 10.0f );
	object oCurTarget = GetFirstObjectInShape(SHAPE_SPHERE, 20.0f,
		GetLocation(OBJECT_SELF), FALSE, OBJECT_TYPE_CREATURE );

	while ( GetIsObjectValid(oCurTarget) )
	{
		int bHealCurTarget = TRUE;
		//Make sure we're not healing self
		if ( oCurTarget == OBJECT_SELF ) {
			//AurPostString( "Don't heal self.", 10, 10, 10.0f );
			bHealCurTarget = FALSE;
		}

		bHealCurTarget;
		//Can't heal the dead ones.
		if ( bHealCurTarget && GetIsDead( oCurTarget ) ) {
			//AurPostString( "Cur Target is already dead.", 10, 10, 10.0f );
			bHealCurTarget = FALSE;
		}

		bHealCurTarget;
		//Heal those we're friendly to
		if ( bHealCurTarget && !(GetIsFriend( oCurTarget ))  ) {
			//AurPostString( "Not friend or neutral to target.", 10, 10, 10.0f );
			bHealCurTarget = FALSE;
		}

		//RWT-OEI 10/05/04
		//If we're NOT Friendly1, only heal droids.
		if ( GetStandardFaction(OBJECT_SELF) != STANDARD_FACTION_FRIENDLY_1 &&
			 GetStandardFaction(OBJECT_SELF) != STANDARD_FACTION_FRIENDLY_2 )
		{
			if ( GetRacialType(oCurTarget) != RACIAL_TYPE_DROID )
			{
				bHealCurTarget = FALSE;
			}
		}

		//RWT-OEI 10/05/04
		//If we're neutral, don't heal anyone
		if ( GetStandardFaction(OBJECT_SELF) == STANDARD_FACTION_NEUTRAL )
		{
			bHealCurTarget = FALSE;
		}

		//We have a target that we might heal now if bHealCurTarget = true
		if ( bHealCurTarget ) {
			//AurPostString( "Target eligible for possible healing.", 10, 10, 5.0f);
			//Determine if cur target has less than 50% HP
			int nCurHP = GetCurrentHitPoints( oCurTarget );
			int nMaxHP = GetMaxHitPoints( oCurTarget );
			int nPercentage = ( nCurHP * 100 ) / nMaxHP;

			int nThreshold = GetLocalNumber(OBJECT_SELF, SW_NUMBER_HEALERAI_THRESHOLD );
			if ( nThreshold < 1 )
				nThreshold = 50;//RWT-OEI 04/13/04 - Default to 50%

			if ( nPercentage < nThreshold ) {
				//AurPostString( "Need to heal this target.", 10, 10, 5.0f );
				//Need to heal this target
				ClearAllActions();

				//Get within 3.5 meters for visual reasons
				float distance = GetDistanceToObject2D( oCurTarget );

				if ( distance > 3.5 ) {
					//We need to move closer to the object before healing
					//AurPostString( "Need move closer new target.", 10, 10, 5.0f);

					//Make sure to store the ID of our current heal target
					//so we know not to seek out a new target
					SetHealTarget( OBJECT_SELF, oCurTarget );
					ActionMoveToObject( oCurTarget, TRUE, 3.0f );
					if (GetIsInCombat() )
						DelayCommand( 3.0, GN_TelosDetermineCombatRound( oIntruder ) );
					return 0;
				} else {
					//Close enough to heal new target
					HealerAIDoHeal( oCurTarget );
					SetHealTarget( OBJECT_SELF, OBJECT_INVALID );
					if ( GetIsInCombat() )
						DelayCommand( 3.0, GN_TelosDetermineCombatRound( oIntruder ));
					return 0;
				}
			} //if percentage < 50
		} //if bHealCurTarget

		oCurTarget = GetNextObjectInShape(SHAPE_SPHERE, 20.0f,
					   GetLocation(OBJECT_SELF), FALSE,
					   OBJECT_TYPE_CREATURE );
	}// while GetObjectIsValid()
	return 0;
}

int GN_TelosRunJediSupportAIRoutine(object oIntruder)
{
	//RWT-OEI 10/19/04 - Don't do ANYTHING if we're in a cutscene...
	if ( GetIsConversationActive() )
	{
		return TRUE;
	}
	object oPoisoned = GN_CheckIfPoisoned();
	talent tUse;
	object oTarget;

	//P.W (May 27, 2003) - Made a change so that Droids can use Jedi Support. Its just defaul AI with an AI check however.
	if(GetRacialType(OBJECT_SELF) == RACIAL_TYPE_DROID)
	{
		return GN_TelosRunDefaultAIRoutine(OBJECT_INVALID);
	}

	//RWT-OEI 10/11/04 - If the player character is just attacking doors
	//or placeables, then don't bother buffing them...
	object oLeader = GetPartyMemberByIndex(0);
	object oLeaderTarget = GetAttackTarget(oLeader);
	if ( !GetSoloMode() )
	{
		if ( GetObjectType( oLeaderTarget ) == OBJECT_TYPE_DOOR ||
			 GetObjectType( oLeaderTarget ) == OBJECT_TYPE_PLACEABLE )
		{
			return FALSE;
		}
	}

	if (GN_CheckSeriesRevitalize() != -1)
	{
		int nDown = GN_CheckIfKnockedOut();
		if ( nDown )
		{
			AurPostString( "Someone is knocked out.", 20, 25, 5.0f );
			if ( GN_TalentMasterRoutine(GEN_TALENT_REVITALIZE, GetFirstPC()) )
			{
				return TRUE;
			}
		}
	}

	if(GetIsObjectValid(oPoisoned))
	{
		if(GN_TalentMasterRoutine(GEN_TALENT_REMOVE_POISON, oPoisoned)) {return TRUE;}
	}

	object oInjured = GN_CheckIfInjured();
	if(GetIsObjectValid(oInjured))
	{
		if(GN_TalentMasterRoutine(GEN_TALENT_HEALING, oInjured)) {return TRUE;}
	}

	if(GN_TalentMasterRoutine(GEN_TALENT_BUFF, OBJECT_SELF))
	{
		return TRUE;
	}

	oTarget = GN_FindAOETarget();
	GN_MyPrintString("GENERIC DEBUG *************** Jedi Support AI: AOE Target = " + GN_ITS(GetIsObjectValid(oTarget)));
	if(GetIsObjectValid(oTarget))
	{
		if(GetRacialType(oTarget) == RACIAL_TYPE_DROID)
		{
			tUse = GN_GetBossCombatMove(SW_BOSS_ATTACK_TYPE_FORCE_POWER, TRUE);
		}
		else
		{
			tUse = GN_GetBossCombatMove(SW_BOSS_ATTACK_TYPE_FORCE_POWER);
		}
	}
	else
	{
		GN_MyPrintString("GENERIC DEBUG *************** Jedi Support AI: Inside the Party AI Section");

		oTarget = GN_DetermineAttackTarget();

		GN_MyPrintString("GENERIC DEBUG *************** Boss AI: Initial oFind Search = " + GN_ReturnDebugName(oTarget));

		if(GetIsObjectValid(oTarget))
		{
			GN_MyPrintString("GENERIC DEBUG *************** Jedi Support AI: Valid oTarget Set As = " + GN_ReturnDebugName(oTarget));
			if(GetRacialType(oTarget) == RACIAL_TYPE_DROID)
			{
				tUse = GN_GetBossCombatMove(SW_BOSS_ATTACK_TYPE_NPC, TRUE);
			}
			else
			{
				tUse = GN_GetBossCombatMove(SW_BOSS_ATTACK_TYPE_NPC);
			}
		}
	}
	tUse = GN_CheckThrowLightSaberUsage(oTarget, tUse);
	tUse = GN_CheckNonDroidForcePower(oTarget, tUse);
	if(GetIsObjectValid(oTarget) && GetIsTalentValid(tUse))
	{
		GN_MyPrintString("GENERIC DEBUG *************** Clear 1450");
		ClearAllActions();
		ActionUseTalentOnObject(tUse, oTarget);
		return TRUE;
	}
	GN_MyPrintString("GENERIC DEBUG *************** Jedi Support AI: Fall Through");
	return GN_TelosRunDefaultAIRoutine(OBJECT_INVALID);
}

int GN_TelosRunRangedSupportAIRoutine(object oIntruder) {
	if ((!IsObjectPartyMember(OBJECT_SELF))) {
		return 0;
	}
	object oLeader = GetPartyLeader();
	if ((OBJECT_SELF == oLeader)) {
		return 0;
	}
	if ((GetCurrentHitPoints(OBJECT_SELF) < 1)) {
		return 0;
	}
	if (GN_CheckRangedPreferred()) {
		return 0;
	}
	GN_TelosRunDefaultAIRoutine(oIntruder);
	return 0;
}

// Party handling reconstructed from tr_dojo_out in 262TEL.
void RestoreDojoParty() {
	int nIndex;
	string sTag;
	int nNPC;
	object oNPC;
	nIndex = 0;
	while ((nIndex < GetGlobalNumber("403DXN_Battle_CNPCs"))) {
		nNPC = GetGlobalNumber(("403DXN_Battle_CNPC" + IntToString(nIndex)));
		switch (nNPC) {
			case 4:
				sTag = "handmaiden";
				break;
			case 3:
				sTag = "g0t0";
				break;
			case 2:
				sTag = "mand";
				break;
			case 1:
				sTag = "baodur";
				break;
			case 5:
				sTag = "hk47";
				break;
			case 0:
				sTag = "atton";
				break;
			case 6:
				sTag = "kreia";
				break;
			case 8:
				sTag = "t3m4";
				break;
			case 9:
				sTag = "visas";
				break;
			case 7:
				sTag = "mira";
				break;
			case 10:
				sTag = "hanharr";
				break;
			case 11:
				sTag = "disciple";
				break;
		}
		oNPC = GetObjectByTag(sTag, 0);
		AddPartyMember(nNPC, oNPC);
		SetCommandable(1, oNPC);
		ChangeToStandardFaction(oNPC, 2);
		AssignCommand(oNPC, ClearAllActions());
		AurPostString(("Restoring Party Member " + GetTag(oNPC)), 5, (3 + nIndex), 5.0);
		(nIndex++);
	}
}
