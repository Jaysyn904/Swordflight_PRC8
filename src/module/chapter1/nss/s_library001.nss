//Library of common custom functions

//DECLARATIONS

//If oTarget is charmed or dominated,this produces a modifier for relevant skill checks based on oCharmer's (usu. a PC's) level.
//Subtract this value from DC of the skill check.
//Returns 0 if oTarget is not charmed or dominated.
int GetEasyMark(object oTarget, object oCharmer);

//Apply effects of drunkenness to oDrunk
//Reduces Dexterity, Intelligence, Wisdom, and Charisma attributes
//Reduces Attack Rolls
//Reduces Concentration and Discipline Skills
//Gives Immunity to Fear
//Effects removed by resting
void Intoxicate(object oDrunk);

//Jumps oJumper to lJump, and takes any associates he has along with him.
void FullJump(object oJumper, location lJump);

//DEFINITIONS

//Modifies relevant Skill Checks when target is charmed.
//Version of similar Bioware function.
//Modified so adjustment will be based on PC's level
int GetEasyMark(object oTarget, object oCharmer)
{
    int nLevelMod = GetHitDice(oCharmer);
    int nCharmMod = 0;

    if (GetHasSpellEffect(SPELL_CHARM_PERSON, oTarget))
    {
        nCharmMod = 10+nLevelMod;
    }
    else if (GetHasSpellEffect(SPELL_CHARM_MONSTER, oTarget))
    {
        nCharmMod = 10+nLevelMod;
    }
    else if (GetHasSpellEffect(SPELL_CHARM_PERSON_OR_ANIMAL, oTarget))
    {
        nCharmMod = 10+nLevelMod;
    }
    else if (GetHasSpellEffect(SPELL_MASS_CHARM, oTarget))
    {
            nCharmMod = 15+nLevelMod;
    }
    else if (GetHasSpellEffect(SPELL_DOMINATE_MONSTER, oTarget))
    {
            nCharmMod = 20+nLevelMod;
    }
    else if (GetHasSpellEffect(SPELL_DOMINATE_ANIMAL, oTarget))
    {
            nCharmMod = 20+nLevelMod;
    }
    else if (GetHasSpellEffect(SPELL_DOMINATE_PERSON, oTarget))
    {
        nCharmMod = 20+nLevelMod;
    }
    return nCharmMod;
}

//Apply effects of drunkenness to oPC
void Intoxicate(object oDrunk)
 {
  int nRnd=d3(1);
  effect eAttpen=ExtraordinaryEffect(EffectAttackDecrease(nRnd));
  effect eDexpen=ExtraordinaryEffect(EffectAbilityDecrease(ABILITY_DEXTERITY,nRnd));
  effect eIntpen=ExtraordinaryEffect(EffectAbilityDecrease(ABILITY_INTELLIGENCE,nRnd));
  effect eWispen=ExtraordinaryEffect(EffectAbilityDecrease(ABILITY_WISDOM,nRnd));
  effect eChapen=ExtraordinaryEffect(EffectAbilityDecrease(ABILITY_CHARISMA,nRnd));
  effect eSkillpen1=ExtraordinaryEffect(EffectSkillDecrease(SKILL_DISCIPLINE,nRnd));
  effect eSkillpen2=ExtraordinaryEffect(EffectSkillDecrease(SKILL_CONCENTRATION,nRnd));
  effect eFearimm=ExtraordinaryEffect(EffectImmunity(IMMUNITY_TYPE_FEAR));

  ApplyEffectToObject(DURATION_TYPE_PERMANENT,eAttpen,oDrunk);
  ApplyEffectToObject(DURATION_TYPE_PERMANENT,eDexpen,oDrunk);
  ApplyEffectToObject(DURATION_TYPE_PERMANENT,eIntpen,oDrunk);
  ApplyEffectToObject(DURATION_TYPE_PERMANENT,eWispen,oDrunk);
  ApplyEffectToObject(DURATION_TYPE_PERMANENT,eChapen,oDrunk);
  ApplyEffectToObject(DURATION_TYPE_PERMANENT,eSkillpen1,oDrunk);
  ApplyEffectToObject(DURATION_TYPE_PERMANENT,eSkillpen2,oDrunk);
  ApplyEffectToObject(DURATION_TYPE_PERMANENT,eFearimm,oDrunk);

  if (GetIsPC(oDrunk))
   {
    AdjustAlignment(oDrunk,ALIGNMENT_CHAOTIC,1);
    FloatingTextStringOnCreature("You have had too much to drink.",oDrunk);
    DelayCommand(1.0,AssignCommand(oDrunk,ActionPlayAnimation(ANIMATION_FIREFORGET_VICTORY1)));
    DelayCommand(1.0,AssignCommand(oDrunk,ActionSpeakString("Ah'm da greatisht avenshurer ever!")));
   }
 }


//Jumps oJumper to lDestination, and takes any associates he has along with him.
//Note this will need to be modified in a module where Player can have more than three henchmen.
void FullJump(object oJumper, location lJump)
 {
  object oAnimal=GetAssociate(ASSOCIATE_TYPE_ANIMALCOMPANION, oJumper);
  object oFamiliar=GetAssociate(ASSOCIATE_TYPE_FAMILIAR, oJumper);
  object oHenchman1=GetAssociate(ASSOCIATE_TYPE_HENCHMAN, oJumper, 1);
  object oHenchman2=GetAssociate(ASSOCIATE_TYPE_HENCHMAN, oJumper, 2);
  object oHenchman3=GetAssociate(ASSOCIATE_TYPE_HENCHMAN, oJumper, 3);
  object oSummoned=GetAssociate(ASSOCIATE_TYPE_SUMMONED, oJumper);
  object oDominated=GetAssociate(ASSOCIATE_TYPE_DOMINATED, oJumper);

  AssignCommand(oJumper,JumpToLocation(lJump));

  if (oAnimal != OBJECT_INVALID)
      {
       AssignCommand(oAnimal, JumpToLocation(lJump));
      }

  if (oFamiliar != OBJECT_INVALID)
      {
       AssignCommand(oFamiliar, JumpToLocation(lJump));
      }

  if (oHenchman1 != OBJECT_INVALID)
      {
       AssignCommand(oHenchman1, JumpToLocation(lJump));
      }

  if (oHenchman2 != OBJECT_INVALID)
      {
       AssignCommand(oHenchman2, JumpToLocation(lJump));
      }

  if (oHenchman3 != OBJECT_INVALID)
      {
       AssignCommand(oHenchman3, JumpToLocation(lJump));
      }

  if (oSummoned != OBJECT_INVALID)
      {
       AssignCommand(oSummoned, JumpToLocation(lJump));
      }

  if (oDominated != OBJECT_INVALID)
      {
       AssignCommand(oDominated, JumpToLocation(lJump));
      }
 }

//void main() {}
