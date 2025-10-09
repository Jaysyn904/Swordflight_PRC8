//Library of common custom functions

#include "prc_class_const"
#include "prc_inc_racial"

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

//Jumps oJumper to lJump, and makes sure any associates he has come along with him.
//(Useful in jumps between different points in the same area.)
void FullJump(object oJumper, location lJump);

//Sets a Custom Token equivalent to whichever "Turning" Class (if any) PC has most levels in: Cleric, Paladin or Blackguard.
void SetTurnerToken(object oAdventurer);

//Sets a Custom Token equivalent to whichever "healer" class (if any) PC has most levels in: Cleric, Druid, Paladin or Ranger.
void SetHealerToken(object oAdventurer);

//if oAdventurer is either a Ranger or Druid,
//Sets a Custom Token equivalent to whichever class he has more levels in.
void SetNatureToken(object oAdventurer);

//Sets Custom Tokens equivalent to whatever class oAdventurer has the most levels in.
//Refinement of standard class token, which always uses first class.
//Token 104: class
//Token 105: Class
//Token 106: a/an class
//Token 107: A/An class
//Token 108: class(e)s
void SetClassToken(object oAdventurer);

//Determine if PC belongs to a class that would be considered unusual for one of his race,
//and set appropriate int & token for this.
//Must have at least 2 levels, minimizing effect of splash classing done solely for powerbuilding reasons.
void SetOddClass(object oAdventurer);

//Gives oRock complete immunity to every type of damage.
//Useful for making doors that can be unlocked or opened by the Knock Spell (unlike plot doors which are unaffected by this spell),
//but that cannot be bashed down.
void MakeIndestructible(object oRock);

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
//Note this will need to be modified in a module where Player can have more than five henchmen.
void FullJump(object oJumper, location lJump)
 {
  object oAnimal=GetAssociate(ASSOCIATE_TYPE_ANIMALCOMPANION, oJumper);
  object oFamiliar=GetAssociate(ASSOCIATE_TYPE_FAMILIAR, oJumper);
  object oHenchman1=GetAssociate(ASSOCIATE_TYPE_HENCHMAN, oJumper, 1);
  object oHenchman2=GetAssociate(ASSOCIATE_TYPE_HENCHMAN, oJumper, 2);
  object oHenchman3=GetAssociate(ASSOCIATE_TYPE_HENCHMAN, oJumper, 3);
  object oHenchman4=GetAssociate(ASSOCIATE_TYPE_HENCHMAN, oJumper, 4);
  object oHenchman5=GetAssociate(ASSOCIATE_TYPE_HENCHMAN, oJumper, 5);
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

  if (oHenchman4 != OBJECT_INVALID)
      {
       AssignCommand(oHenchman3, JumpToLocation(lJump));
      }

  if (oHenchman5 != OBJECT_INVALID)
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

//Determine what type of "turner" should be considered dominant
void SetTurnerToken(object oAdventurer)
 {
  int nTurnA=GetLevelByClass(CLASS_TYPE_CLERIC,oAdventurer);
  int nTurnB=GetLevelByClass(CLASS_TYPE_PALADIN,oAdventurer);
  int nTurnC=GetLevelByClass(CLASS_TYPE_BLACKGUARD,oAdventurer);
  int nTurnZ=nTurnA+nTurnB+nTurnC;

  if (nTurnZ > 0 && nTurnA >= nTurnB && nTurnA >= nTurnC)
   {
    SetCustomToken(66119,"Cleric");
   }

  else if (nTurnZ > 0 && nTurnC > 2 && nTurnC >= nTurnA && nTurnC >= nTurnB)
   {
    SetCustomToken(66119,"Blackguard");
   }

  else if (nTurnZ > 0 && nTurnB > 2 && nTurnB >= nTurnA && nTurnB >= nTurnC)
   {
    SetCustomToken(66119,"Paladin");
   }

  else
   {
    SetCustomToken(66119,"divine servant");
   }
 }

//Determine what type of "healer" should be considered dominant
void SetHealerToken(object oAdventurer)
 {
  int nHealA=GetLevelByClass(CLASS_TYPE_CLERIC,oAdventurer);
  int nHealB=GetLevelByClass(CLASS_TYPE_DRUID,oAdventurer);
  int nHealC=GetLevelByClass(CLASS_TYPE_PALADIN,oAdventurer);
  int nHealD=GetLevelByClass(CLASS_TYPE_RANGER,oAdventurer);
  int nHealZ=nHealA+nHealB+nHealC+nHealD;

  if (nHealZ > 0 && nHealA >= nHealB && nHealA >= nHealC && nHealA >= nHealD)
   {
    SetCustomToken(66120,"Cleric");
   }

  else if (nHealZ > 0 && nHealB >= nHealA && nHealB >= nHealC && nHealB >= nHealD)
   {
    SetCustomToken(66120,"Druid");
   }

  else if (nHealZ > 0 && nHealC >= nHealA && nHealC >= nHealB && nHealB >= nHealD)
   {
    SetCustomToken(66120,"Paladin");
   }

  else if (nHealZ > 0 && nHealD >= nHealA && nHealD >= nHealB && nHealD >= nHealC)
   {
    SetCustomToken(66120,"Ranger");
   }

  else
   {
    SetCustomToken(66120,"healer");
   }
 }

//Allows "nature" conversational slots to easily refer to either appropriate class
void SetNatureToken(object oAdventurer)
 {
  int nDruid=GetLevelByClass(CLASS_TYPE_DRUID, oAdventurer);
  int nRanger=GetLevelByClass(CLASS_TYPE_RANGER, oAdventurer);
  int nShaman=GetLevelByClass(CLASS_TYPE_SHAMAN, oAdventurer);
  int nTotemist=GetLevelByClass(CLASS_TYPE_TOTEMIST, oAdventurer);
  
  if (nDruid+nRanger >= 1 && nRanger > nDruid)
   {
    SetCustomToken(66103,"ranger");
   }

  else if (nDruid+nRanger >= 1)
   {
    SetCustomToken(66103,"druid");
   }
   
  if (nShaman+nRanger >= 1 && nShaman > nDruid)
   {
    SetCustomToken(66103,"shaman");
   }
  else if (nDruid+nShaman >= 1)
   {
    SetCustomToken(66103,"druid");
   }
  if (nShaman+nTotemist >= 1 && nTotemist > nDruid)
   {
    SetCustomToken(66103,"totemist");
   }
  else if (nDruid+nTotemist >= 1)
   {
    SetCustomToken(66103,"druid");
   }
   
  else
   {
    SetCustomToken(66103,"forester");
   }
  }

//Sets a Custom Token equivalent to whatever class oAdventurer has the most levels in.
//Refinement of standard class token, which always uses first class.
//With this a PC with, e.g., 2 lvls of rogue and 8 lvls of fighter (but who took rogue first)
//can be referred to in conversations more appropriately as a "fighter" not a "rogue".
void SetClassToken(object oAdventurer)
{
    // Gather all class and level data
    int nClass1 = GetClassByPosition(1, oAdventurer);
    int nClass2 = GetClassByPosition(2, oAdventurer);
    int nClass3 = GetClassByPosition(3, oAdventurer);
    int nClass4 = GetClassByPosition(4, oAdventurer);
    int nClass5 = GetClassByPosition(5, oAdventurer);
    int nClass6 = GetClassByPosition(6, oAdventurer);
    int nClass7 = GetClassByPosition(7, oAdventurer);
    int nClass8 = GetClassByPosition(8, oAdventurer);

    int nLevel1 = GetLevelByClass(nClass1, oAdventurer);
    int nLevel2 = GetLevelByClass(nClass2, oAdventurer);
    int nLevel3 = GetLevelByClass(nClass3, oAdventurer);
    int nLevel4 = GetLevelByClass(nClass4, oAdventurer);
    int nLevel5 = GetLevelByClass(nClass5, oAdventurer);
    int nLevel6 = GetLevelByClass(nClass6, oAdventurer);
    int nLevel7 = GetLevelByClass(nClass7, oAdventurer);
    int nLevel8 = GetLevelByClass(nClass8, oAdventurer);

    int nGender = GetGender(oAdventurer);

    // Check for elemental kineticist feats
    int nAceto = GetHasFeat(2849); // Acetokineticist
    int nCryo = GetHasFeat(2847);  // Cryokineticist
    int nElectro = GetHasFeat(2850); // Electrokineticist
    int nPyro = GetHasFeat(2846);  // Pyrokineticist

    // Determine the class with the highest level
    int nHighestLevel = nLevel1;
    int nClass = nClass1;

    if (nLevel2 > nHighestLevel)
    {
        nHighestLevel = nLevel2;
        nClass = nClass2;
    }
    if (nLevel3 > nHighestLevel)
    {
        nHighestLevel = nLevel3;
        nClass = nClass3;
    }
    if (nLevel4 > nHighestLevel)
    {
        nHighestLevel = nLevel4;
        nClass = nClass4;
    }
    if (nLevel5 > nHighestLevel)
    {
        nHighestLevel = nLevel5;
        nClass = nClass5;
    }
    if (nLevel6 > nHighestLevel)
    {
        nHighestLevel = nLevel6;
        nClass = nClass6;
    }
    if (nLevel7 > nHighestLevel)
    {
        nHighestLevel = nLevel7;
        nClass = nClass7;
    }
    if (nLevel8 > nHighestLevel)
    {
        nHighestLevel = nLevel8;
        nClass = nClass8;
    }

    // Handle ties (e.g., prioritize earlier class positions in case of equal levels)
    if (nHighestLevel == nLevel1) nClass = nClass1;
    else if (nHighestLevel == nLevel2) nClass = nClass2;
    else if (nHighestLevel == nLevel3) nClass = nClass3;
    else if (nHighestLevel == nLevel4) nClass = nClass4;
    else if (nHighestLevel == nLevel5) nClass = nClass5;
    else if (nHighestLevel == nLevel6) nClass = nClass6;
    else if (nHighestLevel == nLevel7) nClass = nClass7;
    else if (nHighestLevel == nLevel8) nClass = nClass8;

    // Bioware classes (set tokens based on nClass)
    if (nClass == CLASS_TYPE_ARCANE_ARCHER)
    {
        SetCustomToken(66104, "arcane archer");
        SetCustomToken(66105, "Arcane Archer");
        SetCustomToken(66106, "an arcane archer");
        SetCustomToken(66107, "An arcane archer");
        SetCustomToken(66108, "arcane archers");
    }
    else if (nClass == CLASS_TYPE_ASSASSIN)
    {
        SetCustomToken(66104, "assassin");
        SetCustomToken(66105, "Assassin");
        SetCustomToken(66106, "an assassin");
        SetCustomToken(66107, "An assassin");
        SetCustomToken(66108, "assassins");
    }

    // Add handling for elemental kineticists
    if (nPyro)
    {
        SetCustomToken(66104, "pyrokineticist");
        SetCustomToken(66105, "Pyrokineticist");
        SetCustomToken(66106, "a pyrokineticist");
        SetCustomToken(66107, "A pyrokineticist");
        SetCustomToken(66108, "pyrokineticists");
    }
    else if (nCryo)
    {
        SetCustomToken(66104, "cryokineticist");
        SetCustomToken(66105, "Cryokineticist");
        SetCustomToken(66106, "a cryokineticist");
        SetCustomToken(66107, "A cryokineticist");
        SetCustomToken(66108, "cryokineticists");
    }
    else if (nElectro)
    {
        SetCustomToken(66104, "electrokineticist");
        SetCustomToken(66105, "Electrokineticist");
        SetCustomToken(66106, "an electrokineticist");
        SetCustomToken(66107, "An electrokineticist");
        SetCustomToken(66108, "electrokineticists");
    }
    else if (nAceto)
    {
        SetCustomToken(66104, "acetokineticist");
        SetCustomToken(66105, "Acetokineticist");
        SetCustomToken(66106, "an acetokineticist");
        SetCustomToken(66107, "An acetokineticist");
        SetCustomToken(66108, "acetokineticists");
    }

  else if (nClass==CLASS_TYPE_BARBARIAN)
   {
    SetCustomToken(66104,"barbarian");
    SetCustomToken(66105,"Barbarian");
    SetCustomToken(66106,"a barbarian");
    SetCustomToken(66107,"A barbarian");
    SetCustomToken(66108,"barbarians");
   }

  else if (nClass==CLASS_TYPE_BARD)
   {
    SetCustomToken(66104,"bard");
    SetCustomToken(66105,"Bard");
    SetCustomToken(66106,"a bard");
    SetCustomToken(66107,"A bard");
    SetCustomToken(66108,"bards");
   }

  else if (nClass==CLASS_TYPE_BLACKGUARD)
   {
    SetCustomToken(66104,"blackguard");
    SetCustomToken(66105,"Blackguard");
    SetCustomToken(66106,"a blackguard");
    SetCustomToken(66107,"A blackguard");
    SetCustomToken(66108,"blackguards");
   }

  else if (nClass==CLASS_TYPE_CLERIC)
   {
    SetCustomToken(66104,"cleric");
    SetCustomToken(66105,"Cleric");
    SetCustomToken(66106,"a cleric");
    SetCustomToken(66107,"A Cleric");
    SetCustomToken(66108,"clerics");
   }

  else if (nClass==CLASS_TYPE_DIVINE_CHAMPION)
   {
    SetCustomToken(66104,"divine champion");
    SetCustomToken(66105,"Divine Champion");
    SetCustomToken(66106,"a divine champion");
    SetCustomToken(66107,"A divine champion");
    SetCustomToken(66108,"divine champions");
   }

  else if (nClass==CLASS_TYPE_DRAGON_DISCIPLE)
   {
    SetCustomToken(66104,"dragon disciple");
    SetCustomToken(66105,"Dragon Disciple");
    SetCustomToken(66106,"a dragon disciple");
    SetCustomToken(66107,"A dragon disciple");
    SetCustomToken(66108,"dragon disciples");
   }

  else if (nClass==CLASS_TYPE_DRUID)
   {
    SetCustomToken(66104,"druid");
    SetCustomToken(66105,"Druid");
    SetCustomToken(66106,"a druid");
    SetCustomToken(66107,"A druid");
    SetCustomToken(66108,"druids");
   }

  else if (nClass==CLASS_TYPE_DWARVEN_DEFENDER)
   {
    SetCustomToken(66104,"dwarven defender");
    SetCustomToken(66105,"Dwarven Defender");
    SetCustomToken(66106,"a dwarven defender");
    SetCustomToken(66107,"A dwarven defender");
    SetCustomToken(66108,"dwarven defenders");
   }

  else if (nClass==CLASS_TYPE_FIGHTER)
   {
    SetCustomToken(66104,"fighter");
    SetCustomToken(66105,"Fighter");
    SetCustomToken(66106,"a fighter");
    SetCustomToken(66107,"A fighter");
    SetCustomToken(66108,"fighters");
   }

  else if (nClass==CLASS_TYPE_MONK)
   {
    SetCustomToken(66104,"monk");
    SetCustomToken(66105,"Monk");
    SetCustomToken(66106,"a monk");
    SetCustomToken(66107,"A monk");
    SetCustomToken(66108,"monks");
   }

  else if (nClass==CLASS_TYPE_PALADIN)
   {
    SetCustomToken(66104,"paladin");
    SetCustomToken(66105,"Paladin");
    SetCustomToken(66106,"a paladin");
    SetCustomToken(66107,"A paladin");
    SetCustomToken(66108,"paladins");
   }

  else if (nClass==CLASS_TYPE_PALE_MASTER)
   {
    SetCustomToken(66104,"pale master");
    SetCustomToken(66105,"Pale Master");
    SetCustomToken(66106,"a pale master");
    SetCustomToken(66107,"A pale master");
    SetCustomToken(66108,"pale masters");
   }

  else if (nClass==CLASS_TYPE_RANGER)
   {
    SetCustomToken(66104,"ranger");
    SetCustomToken(66105,"Ranger");
    SetCustomToken(66106,"a ranger");
    SetCustomToken(66107,"A ranger");
    SetCustomToken(66108,"rangers");
   }

  else if (nClass==CLASS_TYPE_ROGUE)
   {
    SetCustomToken(66104,"rogue");
    SetCustomToken(66105,"Rogue");
    SetCustomToken(66106,"a rogue");
    SetCustomToken(66107,"A rogue");
    SetCustomToken(66108,"rogues");
   }

  else if (nClass==CLASS_TYPE_SHADOWDANCER)
   {
    SetCustomToken(66104,"shadowdancer");
    SetCustomToken(66105,"Shadowdancer");
    SetCustomToken(66106,"a shadowdancer");
    SetCustomToken(66107,"A shadowdancer");
    SetCustomToken(66108,"shadowdancers");
   }

  else if (nClass==CLASS_TYPE_SHIFTER)
   {
    SetCustomToken(66104,"shifter");
    SetCustomToken(66105,"Shifter");
    SetCustomToken(66106,"a shifter");
    SetCustomToken(66107,"A shifter");
    SetCustomToken(66108,"shifters");
   }

  else if (nClass==CLASS_TYPE_SORCERER)
   {
    if (nGender==GENDER_FEMALE)
     {
      SetCustomToken(66104,"sorceress");
      SetCustomToken(66105,"Sorceress");
      SetCustomToken(66106,"a sorceress");
      SetCustomToken(66107,"A sorceress");
      SetCustomToken(66108,"sorceresses");
     }

    else
     {
      SetCustomToken(66104,"sorcerer");
      SetCustomToken(66105,"Sorcerer");
      SetCustomToken(66106,"a sorcerer");
      SetCustomToken(66107,"A sorcerer");
      SetCustomToken(66108,"sorcerers");
     }
   }

  else if (nClass==CLASS_TYPE_WEAPON_MASTER)
   {
    SetCustomToken(66104,"weapon master");
    SetCustomToken(66105,"Weapon Master");
    SetCustomToken(66106,"a weapon master");
    SetCustomToken(66107,"A weapon master");
    SetCustomToken(66108,"weapon masters");
   }

  else if (nClass==CLASS_TYPE_WIZARD)
   {
    SetCustomToken(66104,"wizard");
    SetCustomToken(66105,"Wizard");
    SetCustomToken(66106,"a wizard");
    SetCustomToken(66107,"A wizard");
    SetCustomToken(66108,"wizards");
   }

  //always capitalize next two - contain proper nouns
  else if (nClass==CLASS_TYPE_PURPLE_DRAGON_KNIGHT)
   {
    SetCustomToken(66104,"Purple Dragon Knight");
    SetCustomToken(66105,"Purple Dragon Knight");
    SetCustomToken(66106,"a Purple Dragon Knight");
    SetCustomToken(66107,"A Purple Dragon Knight");
    SetCustomToken(66108,"Purple Dragon Knights");
   }

  else if (nClass==CLASS_TYPE_HARPER)
   {
    SetCustomToken(66104,"Harper Scout");
    SetCustomToken(66105,"Harper Scout");
    SetCustomToken(66106,"a Harper Scout");
    SetCustomToken(66107,"A Harper Scout");
    SetCustomToken(66108,"Harper Scouts");
   }

//:: Start PRC classes
	else if (nClass==CLASS_TYPE_UR_PRIEST)
	{
		SetCustomToken(66104,"priest");
		SetCustomToken(66105,"Priest");
		SetCustomToken(66106,"a priest");
		SetCustomToken(66107,"A priest");
		SetCustomToken(66108,"priests");
   }
	else if (nClass==CLASS_TYPE_BINDER)
	{
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }
	else if (nClass==CLASS_TYPE_ANIMA_MAGE)
	{
		SetCustomToken(66104,"mage");
		SetCustomToken(66105,"Mage");
		SetCustomToken(66106,"a mage");
		SetCustomToken(66107,"A mage");
		SetCustomToken(66108,"mages");
   }
	else if (nClass==CLASS_TYPE_KNIGHT_SACRED_SEAL)
   {
		SetCustomToken(66104,"knight");
		SetCustomToken(66105,"Knight");
		SetCustomToken(66106,"a knight");
		SetCustomToken(66107,"A knight");
		SetCustomToken(66108,"knights");
   }
	else if (nClass==CLASS_TYPE_SCION_DANTALION)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }
	else if (nClass==CLASS_TYPE_TENEBROUS_APOSTATE)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }
	else if (nClass==CLASS_TYPE_REAPING_MAULER)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }
	else if (nClass==CLASS_TYPE_SERENE_GUARDIAN)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }
	else if (nClass==CLASS_TYPE_SACREDPURIFIER)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }
	else if (nClass==CLASS_TYPE_OCULAR)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }
	else if (nClass==CLASS_TYPE_BATTLERAGER)
   {
		SetCustomToken(66104,"warrior");
		SetCustomToken(66105,"Warrior");
		SetCustomToken(66106,"a warrior");
		SetCustomToken(66107,"A warrior");
		SetCustomToken(66108,"warriors");
   }
	else if (nClass==CLASS_TYPE_MYSTIC_THEURGE)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }
	else if (nClass==CLASS_TYPE_NINJA_SPY || nClass==CLASS_TYPE_NINJA)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }
	else if (nClass==CLASS_TYPE_SAMURAI)
   {
		SetCustomToken(66104,"samurai");
		SetCustomToken(66105,"Samurai");
		SetCustomToken(66106,"a samurai");
		SetCustomToken(66107,"A samurai");
		SetCustomToken(66108,"samurai");
   }
	else if (nClass==CLASS_TYPE_WARPRIEST)
   {
		SetCustomToken(66104,"priest");
		SetCustomToken(66105,"Priest");
		SetCustomToken(66106,"a priest");
		SetCustomToken(66107,"A priest");
		SetCustomToken(66108,"priests");
   }
	else if (nClass==CLASS_TYPE_SPELLFIRE)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }
	else if (nClass==CLASS_TYPE_VIRTUOSO)
   {
		SetCustomToken(66104,"bard");
		SetCustomToken(66105,"Bard");
		SetCustomToken(66106,"a bard");
		SetCustomToken(66107,"A bard");
		SetCustomToken(66108,"bards");
   }
	else if (nClass==CLASS_TYPE_MARSHAL)
   {
		SetCustomToken(66104,"warrior");
		SetCustomToken(66105,"Warrior");
		SetCustomToken(66106,"a warrior");
		SetCustomToken(66107,"A warrior");
		SetCustomToken(66108,"warriors");
   }
	else if (nClass==CLASS_TYPE_SWASHBUCKLER)
   {
		SetCustomToken(66104,"swashbuckler");
		SetCustomToken(66105,"Swashbuckler");
		SetCustomToken(66106,"a swashbuckler");
		SetCustomToken(66107,"A swashbuckler");
		SetCustomToken(66108,"swashbucklers");
   }   
	else if (nClass==CLASS_TYPE_HEXBLADE)
   {
		SetCustomToken(66104,"spellblade");
		SetCustomToken(66105,"Spellblade");
		SetCustomToken(66106,"a spellblade");
		SetCustomToken(66107,"A spellblade");
		SetCustomToken(66108,"spellblades");
   }   
	else if (nClass==CLASS_TYPE_DUSKBLADE)
   {
		SetCustomToken(66104,"spellblade");
		SetCustomToken(66105,"Spellblade");
		SetCustomToken(66106,"a spellblade");
		SetCustomToken(66107,"A spellblade");
		SetCustomToken(66108,"spellblades");
   }   
	else if (nClass==CLASS_TYPE_SCOUT)
   {
		SetCustomToken(66104,"scout");
		SetCustomToken(66105,"Scout");
		SetCustomToken(66106,"a scout");
		SetCustomToken(66107,"A scout");
		SetCustomToken(66108,"scouts");
   }   
	else if (nClass==CLASS_TYPE_HEALER)
   {
		SetCustomToken(66104,"healer");
		SetCustomToken(66105,"Healer");
		SetCustomToken(66106,"a healer");
		SetCustomToken(66107,"A healer");
		SetCustomToken(66108,"healers");
   }   
	else if (nClass==CLASS_TYPE_MAGEKILLER)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }   
	else if (nClass==CLASS_TYPE_HARPERMAGE)
   {
		SetCustomToken(66104,"Harper");
		SetCustomToken(66105,"Harper");
		SetCustomToken(66106,"a Harper");
		SetCustomToken(66107,"A Harper");
		SetCustomToken(66108,"Harpers");
   }   
	else if (nClass==CLASS_TYPE_SPELLSWORD)
   {
		SetCustomToken(66104,"spellblade");
		SetCustomToken(66105,"Spellblade");
		SetCustomToken(66106,"a spellblade");
		SetCustomToken(66107,"A spellblade");
		SetCustomToken(66108,"spellblades");
   }   
	else if (nClass==CLASS_TYPE_ACOLYTE)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }   
	else if (nClass==CLASS_TYPE_UNSEEN_SEER)
   {
		SetCustomToken(66104,"mage");
		SetCustomToken(66105,"Mage");
		SetCustomToken(66106,"a mage");
		SetCustomToken(66107,"A mage");
		SetCustomToken(66108,"mages");
   }   
	else if (nClass==CLASS_TYPE_ELDRITCH_KNIGHT)
   {
		SetCustomToken(66104,"spellblade");
		SetCustomToken(66105,"Spellblade");
		SetCustomToken(66106,"a spellblade");
		SetCustomToken(66107,"A spellblade");
		SetCustomToken(66108,"spellblades");
   }   
	else if (nClass==CLASS_TYPE_ELEMENTAL_SAVANT)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }   
	else if (nClass==CLASS_TYPE_FACTOTUM)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }   
	else if (nClass==CLASS_TYPE_CELEBRANT_SHARESS)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }   
	else if (nClass==CLASS_TYPE_CULTIST_SHATTERED_PEAK)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }   
	else if (nClass==CLASS_TYPE_FORSAKER)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }   
	else if (nClass==CLASS_TYPE_INCARNATE)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }   
	else if (nClass==CLASS_TYPE_SOULBORN)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }   
	else if (nClass==CLASS_TYPE_TOTEMIST)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }   
	else if (nClass==CLASS_TYPE_BEGUILER)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }   
	else if (nClass==CLASS_TYPE_DUELIST)
   {
		SetCustomToken(66104,"duelist");
		SetCustomToken(66105,"Duelist");
		SetCustomToken(66106,"a duelist");
		SetCustomToken(66107,"A duelist");
		SetCustomToken(66108,"duelists");
   }      
	else if (nClass==CLASS_TYPE_HIEROPHANT)
   {
		SetCustomToken(66104,"priest");
		SetCustomToken(66105,"Priest");
		SetCustomToken(66106,"a priest");
		SetCustomToken(66107,"A priest");
		SetCustomToken(66108,"priests");
   }  
	else if (nClass==CLASS_TYPE_RED_AVENGER)
   {
		SetCustomToken(66104,"monk");
		SetCustomToken(66105,"monk");
		SetCustomToken(66106,"a monk");
		SetCustomToken(66107,"A monk");
		SetCustomToken(66108,"monks");
   }  
	else if (nClass==CLASS_TYPE_KNIGHT_CHALICE)
   {
		SetCustomToken(66104,"knight");
		SetCustomToken(66105,"Knight");
		SetCustomToken(66106,"a knight");
		SetCustomToken(66107,"A knight");
		SetCustomToken(66108,"knights");
   }  
	else if (nClass==CLASS_TYPE_HATHRAN)
   {
		SetCustomToken(66104,"witch");
		SetCustomToken(66105,"Witch");
		SetCustomToken(66106,"a witch");
		SetCustomToken(66107,"A witch");
		SetCustomToken(66108,"witches");
   }  
	else if (nClass==CLASS_TYPE_IRONSOUL_FORGEMASTER)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }  
	else if (nClass==CLASS_TYPE_STORMLORD)
   {
		SetCustomToken(66104,"Stormlord");
		SetCustomToken(66105,"Stormlord");
		SetCustomToken(66106,"a Stormlord");
		SetCustomToken(66107,"A Stormlord");
		SetCustomToken(66108,"Stormlords");
   }  
	else if (nClass==CLASS_TYPE_HEARTWARDER)
   {
		SetCustomToken(66104,"Heartwarder");
		SetCustomToken(66105,"Heartwarder");
		SetCustomToken(66106,"a Heartwarder");
		SetCustomToken(66107,"A Heartwarder");
		SetCustomToken(66108,"Heartwarders");
   }  
	else if (nClass==CLASS_TYPE_FISTRAZIEL)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }  
	else if (nClass==CLASS_TYPE_VASSAL)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }  
	else if (nClass==CLASS_TYPE_LICH)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }  
	else if (nClass==CLASS_TYPE_PNP_SHIFTER)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }  
	else if (nClass==CLASS_TYPE_COC)
   {
		SetCustomToken(66104,"champion");
		SetCustomToken(66105,"Champion");
		SetCustomToken(66106,"a champion");
		SetCustomToken(66107,"A champion");
		SetCustomToken(66108,"champions");
   }  
	else if (nClass==CLASS_TYPE_SUBLIME_CHORD)
   {
		SetCustomToken(66104,"bard");
		SetCustomToken(66105,"Bard");
		SetCustomToken(66106,"a bard");
		SetCustomToken(66107,"A bard");
		SetCustomToken(66108,"bards");
   }  
	else if (nClass==CLASS_TYPE_ARTIFICER)
   {
		SetCustomToken(66104,"mage");
		SetCustomToken(66105,"Mage");
		SetCustomToken(66106,"a mage");
		SetCustomToken(66107,"A mage");
		SetCustomToken(66108,"mages");
   }  
	else if (nClass==CLASS_TYPE_FMM)
   {
		SetCustomToken(66104,"mage");
		SetCustomToken(66105,"Mage");
		SetCustomToken(66106,"a mage");
		SetCustomToken(66107,"A mage");
		SetCustomToken(66108,"mages");
   }  
	else if (nClass==CLASS_TYPE_WILD_MAGE)
   {
		SetCustomToken(66104,"mage");
		SetCustomToken(66105,"Mage");
		SetCustomToken(66106,"a mage");
		SetCustomToken(66107,"A mage");
		SetCustomToken(66108,"mages");
   }  
	else if (nClass==CLASS_TYPE_SHADOWSMITH)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }  
	else if (nClass==CLASS_TYPE_ABJURANT_CHAMPION)
   {
		SetCustomToken(66104,"spellblade");
		SetCustomToken(66105,"Spellblade");
		SetCustomToken(66106,"a spellblade");
		SetCustomToken(66107,"A spellblade");
		SetCustomToken(66108,"spellblades");
   }  
	else if (nClass==CLASS_TYPE_ARCHMAGE)
   {
		SetCustomToken(66104,"archmage");
		SetCustomToken(66105,"Archmage");
		SetCustomToken(66106,"an archmage");
		SetCustomToken(66107,"An archmage");
		SetCustomToken(66108,"archmages");
   }  	
	else if (nClass==CLASS_TYPE_OOZEMASTER)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }  
	else if (nClass==CLASS_TYPE_PSYCHIC_ROGUE)
   {
		SetCustomToken(66104,"rogue");
		SetCustomToken(66105,"rogue");
		SetCustomToken(66106,"a rogue");
		SetCustomToken(66107,"A rogue");
		SetCustomToken(66108,"rogues");
   }  
	else if (nClass==CLASS_TYPE_SPELLDANCER)
   {
		SetCustomToken(66104,"mage");
		SetCustomToken(66105,"Mage");
		SetCustomToken(66106,"a mage");
		SetCustomToken(66107,"A mage");
		SetCustomToken(66108,"mages");
   }  
	else if (nClass==CLASS_TYPE_KNIGHT_WEAVE)
   {
		SetCustomToken(66104,"knight");
		SetCustomToken(66105,"Knight");
		SetCustomToken(66106,"a knight");
		SetCustomToken(66107,"A knight");
		SetCustomToken(66108,"knights");
   }  
	else if (nClass==CLASS_TYPE_JUDICATOR)
   {
		SetCustomToken(66104,"warrior");
		SetCustomToken(66105,"Warrior");
		SetCustomToken(66106,"a warrior");
		SetCustomToken(66107,"A warrior");
		SetCustomToken(66108,"warriors");
   }  
	else if (nClass==CLASS_TYPE_SHADOWBANE_INQUISITOR)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }  
	else if (nClass==CLASS_TYPE_SHADOWBANE_STALKER)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }  
	else if (nClass==CLASS_TYPE_WAR_WIZARD_OF_CORMYR)
   {
		SetCustomToken(66104,"mage");
		SetCustomToken(66105,"Mage");
		SetCustomToken(66106,"a mage");
		SetCustomToken(66107,"A mage");
		SetCustomToken(66108,"mages");
   }  
	else if (nClass==CLASS_TYPE_UMBRAL_DISCIPLE)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }  	
   else if (nClass==CLASS_TYPE_ALIENIST)
   {
		SetCustomToken(66104,"mage");
		SetCustomToken(66105,"Mage");
		SetCustomToken(66106,"a mage");
		SetCustomToken(66107,"A mage");
		SetCustomToken(66108,"mages");
   }  	
   else if (nClass==CLASS_TYPE_BLACK_BLOOD_CULTIST)
   {
		SetCustomToken(66104,"warrior");
		SetCustomToken(66105,"Warrior");
		SetCustomToken(66106,"a warrior");
		SetCustomToken(66107,"A warrior");
		SetCustomToken(66108,"warriors");
   }  
	else if (nClass==CLASS_TYPE_WARLOCK)
   {
		SetCustomToken(66104,"warlock");
		SetCustomToken(66105,"Warlock");
		SetCustomToken(66106,"a warlock");
		SetCustomToken(66107,"A warlock");
		SetCustomToken(66108,"warlocks");
   }  
	else if (nClass==CLASS_TYPE_ANTI_PALADIN)
   {
		SetCustomToken(66104,"warrior");
		SetCustomToken(66105,"Warrior");
		SetCustomToken(66106,"a warrior");
		SetCustomToken(66107,"A warrior");
		SetCustomToken(66108,"warriors");
   }  	
   else if (nClass==CLASS_TYPE_DRAGONSONG_LYRIST)
   {
		SetCustomToken(66104,"bard");
		SetCustomToken(66105,"Bard");
		SetCustomToken(66106,"a bard");
		SetCustomToken(66107,"A bard");
		SetCustomToken(66108,"bards");
   }  	
   else if (nClass==CLASS_TYPE_SPINEMELD_WARRIOR)
   {
		SetCustomToken(66104,"warrior");
		SetCustomToken(66105,"Warrior");
		SetCustomToken(66106,"a warrior");
		SetCustomToken(66107,"A warrior");
		SetCustomToken(66108,"warriors");
   }  	
   else if (nClass==CLASS_TYPE_NIGHTSHADE)
   {
		SetCustomToken(66104,"rogue");
		SetCustomToken(66105,"Rogue");
		SetCustomToken(66106,"a rogue");
		SetCustomToken(66107,"A rogue");
		SetCustomToken(66108,"rogues");
   }  	
   else if (nClass==CLASS_TYPE_SHADOW_ADEPT)
   {
		SetCustomToken(66104,"mage");
		SetCustomToken(66105,"Mage");
		SetCustomToken(66106,"a mage");
		SetCustomToken(66107,"A mage");
		SetCustomToken(66108,"mages");
   }  
	else if (nClass==CLASS_TYPE_SOLDIER_OF_LIGHT)
   {
		SetCustomToken(66104,"warrior");
		SetCustomToken(66105,"Warrior");
		SetCustomToken(66106,"a warrior");
		SetCustomToken(66107,"A warrior");
		SetCustomToken(66108,"warriors");
   }  
	else if (nClass==CLASS_TYPE_SAPPHIRE_HIERARCH)
   {
		SetCustomToken(66104,"mage");
		SetCustomToken(66105,"Mage");
		SetCustomToken(66106,"a mage");
		SetCustomToken(66107,"A mage");
		SetCustomToken(66108,"mages");
   }  
	else if (nClass==CLASS_TYPE_SHADOWLORD)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }  
	else if (nClass==CLASS_TYPE_BONDED_SUMMONNER)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }  
	else if (nClass==CLASS_TYPE_INITIATE_DRACONIC)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }  
	else if (nClass==CLASS_TYPE_TEMPUS)
   {
		SetCustomToken(66104,"Battleguard");
		SetCustomToken(66105,"Battleguard");
		SetCustomToken(66106,"a Battleguard");
		SetCustomToken(66107,"A Battleguard");
		SetCustomToken(66108,"Battleguards");
   }  
	else if (nClass==CLASS_TYPE_BLADESINGER)
   {
		SetCustomToken(66104,"spellblade");
		SetCustomToken(66105,"Spellblade");
		SetCustomToken(66106,"a spellblade");
		SetCustomToken(66107,"A spellblade");
		SetCustomToken(66108,"spellblades");	
   }  
	else if (nClass==CLASS_TYPE_SOULCASTER)
   {
		SetCustomToken(66104,"mage");
		SetCustomToken(66105,"Mage");
		SetCustomToken(66106,"a mage");
		SetCustomToken(66107,"A mage");
		SetCustomToken(66108,"mages");
   }  
	else if (nClass==CLASS_TYPE_SACREDFIST)
   {
		SetCustomToken(66104,"monk");
		SetCustomToken(66105,"monk");
		SetCustomToken(66106,"a monk");
		SetCustomToken(66107,"A monk");
		SetCustomToken(66108,"monks");
   }  
	else if (nClass==CLASS_TYPE_LEGENDARY_DREADNOUGHT)
   {
		SetCustomToken(66104,"warrior");
		SetCustomToken(66105,"Warrior");
		SetCustomToken(66106,"a warrior");
		SetCustomToken(66107,"A warrior");
		SetCustomToken(66108,"warriors");
   }  
	else if (nClass==CLASS_TYPE_DISC_BAALZEBUL)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }  
	else if (nClass==CLASS_TYPE_MIGHTY_CONTENDER_KORD)
   {
		SetCustomToken(66104,"Contender");
		SetCustomToken(66105,"Contender");
		SetCustomToken(66106,"a Contender");
		SetCustomToken(66107,"A Contender");
		SetCustomToken(66108,"Contenders");
   }  
	else if (nClass==CLASS_TYPE_IAIJUTSU_MASTER)
   {
		SetCustomToken(66104,"warrior");
		SetCustomToken(66105,"Warrior");
		SetCustomToken(66106,"a warrior");
		SetCustomToken(66107,"A warrior");
		SetCustomToken(66108,"warriors");
   }  
	else if (nClass==CLASS_TYPE_DISPATER)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }  
	else if (nClass==CLASS_TYPE_CW_SAMURAI)
   {
		SetCustomToken(66104,"samurai");
		SetCustomToken(66105,"Samurai");
		SetCustomToken(66106,"a samurai");
		SetCustomToken(66107,"A samurai");
		SetCustomToken(66108,"samurai");
   }  
	else if (nClass==CLASS_TYPE_RAVAGER)
   {
		SetCustomToken(66104,"warrior");
		SetCustomToken(66105,"Warrior");
		SetCustomToken(66106,"a warrior");
		SetCustomToken(66107,"A warrior");
		SetCustomToken(66108,"warriors");
   }  
	else if (nClass==CLASS_TYPE_RUNESCARRED)
   {
		SetCustomToken(66104,"warrior");
		SetCustomToken(66105,"Warrior");
		SetCustomToken(66106,"a warrior");
		SetCustomToken(66107,"A warrior");
		SetCustomToken(66108,"warriors");
   }  
	else if (nClass==CLASS_TYPE_BLIGHTLORD)
   {
		SetCustomToken(66104,"Blightlord");
		SetCustomToken(66105,"Blightlord");
		SetCustomToken(66106,"a Blightlord");
		SetCustomToken(66107,"A Blightlord");
		SetCustomToken(66108,"Blightlords");
   }  
	else if (nClass==CLASS_TYPE_SHADOWCASTER)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }  
	else if (nClass==CLASS_TYPE_CHILD_OF_NIGHT)
   {
		SetCustomToken(66104,"rogue");
		SetCustomToken(66105,"Rogue");
		SetCustomToken(66106,"a rogue");
		SetCustomToken(66107,"A rogue");
		SetCustomToken(66108,"rogues");
   }  
	else if (nClass==CLASS_TYPE_MASTER_OF_SHADOW)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }  
	else if (nClass==CLASS_TYPE_NOCTUMANCER)
   {
		SetCustomToken(66104,"mage");
		SetCustomToken(66105,"Mage");
		SetCustomToken(66106,"a mage");
		SetCustomToken(66107,"A mage");
		SetCustomToken(66108,"mages");
   }  
	else if (nClass==CLASS_TYPE_TOTEM_RAGER)
   {
		SetCustomToken(66104,"barbarian");
		SetCustomToken(66105,"Barbarian");
		SetCustomToken(66106,"a barbarian");
		SetCustomToken(66107,"A barbarian");
		SetCustomToken(66108,"barbarians");
   }  
	else if (nClass==CLASS_TYPE_SHADOWBLADE)
   {
		SetCustomToken(66104,"warrior");
		SetCustomToken(66105,"Warrior");
		SetCustomToken(66106,"a warrior");
		SetCustomToken(66107,"A warrior");
		SetCustomToken(66108,"warriors");
   }  
	else if (nClass==CLASS_TYPE_DRAGON_SHAMAN)
   {
		SetCustomToken(66104,"shaman");
		SetCustomToken(66105,"Shaman");
		SetCustomToken(66106,"a shaman");
		SetCustomToken(66107,"A shaman");
		SetCustomToken(66108,"shamans");
   }  	
   else if (nClass==CLASS_TYPE_DRAGONFIRE_ADEPT)
   {
		SetCustomToken(66104,"warlock");
		SetCustomToken(66105,"Warlock");
		SetCustomToken(66106,"a warlock");
		SetCustomToken(66107,"A warlock");
		SetCustomToken(66108,"warlocks");
   }  
	else if (nClass==CLASS_TYPE_PSION)
   {
		SetCustomToken(66104,"psion");
		SetCustomToken(66105,"Psion");
		SetCustomToken(66106,"a psion");
		SetCustomToken(66107,"A psion");
		SetCustomToken(66108,"psions");
   }  
	else if (nClass==CLASS_TYPE_PSYWAR)
   {
		SetCustomToken(66104,"warrior");
		SetCustomToken(66105,"Warrior");
		SetCustomToken(66106,"a warrior");
		SetCustomToken(66107,"A warrior");
		SetCustomToken(66108,"warriors");
   }  
	else if (nClass==CLASS_TYPE_SOULKNIFE)
   {
		SetCustomToken(66104,"warrior");
		SetCustomToken(66105,"Warrior");
		SetCustomToken(66106,"a warrior");
		SetCustomToken(66107,"A warrior");
		SetCustomToken(66108,"warriors");
   }  
	else if (nClass==CLASS_TYPE_WILDER)
   {
		SetCustomToken(66104,"mindbender");
		SetCustomToken(66105,"Mindbender");
		SetCustomToken(66106,"a mindbender");
		SetCustomToken(66107,"A mindbender");
		SetCustomToken(66108,"mindbenders");
   }  
	else if (nClass==CLASS_TYPE_THAYAN_KNIGHT)
   {
		SetCustomToken(66104,"knight");
		SetCustomToken(66105,"Knight");
		SetCustomToken(66106,"a knight");
		SetCustomToken(66107,"A knight");
		SetCustomToken(66108,"knights");
   }  
	else if (nClass==CLASS_TYPE_RED_WIZARD)
   {
		SetCustomToken(66104,"Red Wizard");
		SetCustomToken(66105,"Red Wizard");
		SetCustomToken(66106,"a Red Wizard");
		SetCustomToken(66107,"A Red Wizard");
		SetCustomToken(66108,"Red Wizards");
   }  
	else if (nClass==CLASS_TYPE_TRUENECRO)
   {
		SetCustomToken(66104,"necromancer");
		SetCustomToken(66105,"Necromancer");
		SetCustomToken(66106,"a necromancer");
		SetCustomToken(66107,"A necromancer");
		SetCustomToken(66108,"necromancers");
   }  
	else if (nClass==CLASS_TYPE_ARCTRICK)
   {
		SetCustomToken(66104,"mage");
		SetCustomToken(66105,"Mage");
		SetCustomToken(66106,"a mage");
		SetCustomToken(66107,"A mage");
		SetCustomToken(66108,"mages");
	}  
	else if (nClass==CLASS_TYPE_BLOOD_MAGUS)
   {
		SetCustomToken(66104,"mage");
		SetCustomToken(66105,"Mage");
		SetCustomToken(66106,"a mage");
		SetCustomToken(66107,"A mage");
		SetCustomToken(66108,"mages");
   }  
	else if (nClass==CLASS_TYPE_DIABOLIST)
   {
		SetCustomToken(66104,"warlock");
		SetCustomToken(66105,"Warlock");
		SetCustomToken(66106,"a warlock");
		SetCustomToken(66107,"A warlock");
		SetCustomToken(66108,"warlocks");
   }  
	else if (nClass==CLASS_TYPE_HEXTOR)
   {
		SetCustomToken(66104,"warrior");
		SetCustomToken(66105,"Warrior");
		SetCustomToken(66106,"a warrior");
		SetCustomToken(66107,"A warrior");
		SetCustomToken(66108,"warriors");
   }  
	else if (nClass==CLASS_TYPE_INCANDESCENT_CHAMPION)
   {
		SetCustomToken(66104,"warrior");
		SetCustomToken(66105,"Warrior");
		SetCustomToken(66106,"a warrior");
		SetCustomToken(66107,"A warrior");
		SetCustomToken(66108,"warriors");
   }  
	else if (nClass==CLASS_TYPE_JUSTICEWW)
   {
		SetCustomToken(66104,"warrior");
		SetCustomToken(66105,"Warrior");
		SetCustomToken(66106,"a warrior");
		SetCustomToken(66107,"A warrior");
		SetCustomToken(66108,"warriors");
   }  
	else if (nClass==CLASS_TYPE_ACOLYTE_EGO)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }  
	else if (nClass==CLASS_TYPE_PEERLESS)
   {
		SetCustomToken(66104,"archer");
		SetCustomToken(66105,"Archer");
		SetCustomToken(66106,"an archer");
		SetCustomToken(66107,"An archer");
		SetCustomToken(66108,"archers");
   }  
	else if (nClass==CLASS_TYPE_LASHER)
   {
		SetCustomToken(66104,"warrior");
		SetCustomToken(66105,"Warrior");
		SetCustomToken(66106,"a warrior");
		SetCustomToken(66107,"A warrior");
		SetCustomToken(66108,"warriors");
   }  
	else if (nClass==CLASS_TYPE_ORDER_BOW_INITIATE)
   {
		SetCustomToken(66104,"archer");
		SetCustomToken(66105,"Archer");
		SetCustomToken(66106,"an archer");
		SetCustomToken(66107,"An archer");
		SetCustomToken(66108,"archers");
   }  
	else if (nClass==CLASS_TYPE_HELLFIRE_WARLOCK)
   {
		SetCustomToken(66104,"warlock");
		SetCustomToken(66105,"Warlock");
		SetCustomToken(66106,"a warlock");
		SetCustomToken(66107,"A warlock");
		SetCustomToken(66108,"warlocks");
   }  
	else if (nClass==CLASS_TYPE_ORCUS)
   {
		SetCustomToken(66104,"priest");
		SetCustomToken(66105,"Priest");
		SetCustomToken(66106,"a priest");
		SetCustomToken(66107,"A priest");
		SetCustomToken(66108,"priests");
   }  
	else if (nClass==CLASS_TYPE_SHOU)
   {
		SetCustomToken(66104,"warrior");
		SetCustomToken(66105,"Warrior");
		SetCustomToken(66106,"a warrior");
		SetCustomToken(66107,"A warrior");
		SetCustomToken(66108,"warriors");
   }  
	else if (nClass==CLASS_TYPE_BFZ)
   {
		SetCustomToken(66104,"priest");
		SetCustomToken(66105,"Priest");
		SetCustomToken(66106,"a priest");
		SetCustomToken(66107,"A priest");
		SetCustomToken(66108,"priests");
   }  
	else if (nClass==CLASS_TYPE_SHINING_BLADE)
   {
		SetCustomToken(66104,"warrior");
		SetCustomToken(66105,"Warrior");
		SetCustomToken(66106,"a warrior");
		SetCustomToken(66107,"A warrior");
		SetCustomToken(66108,"warriors");
   }  
	else if (nClass==CLASS_TYPE_KNIGHT_MIDDLECIRCLE)
   {
		SetCustomToken(66104,"knight");
		SetCustomToken(66105,"Knight");
		SetCustomToken(66106,"a knight");
		SetCustomToken(66107,"A knight");
		SetCustomToken(66108,"knights");
   }  
	else if (nClass==CLASS_TYPE_MAESTER)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }  
	else if (nClass==CLASS_TYPE_COMBAT_MEDIC)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }  
	else if (nClass==CLASS_TYPE_OLLAM)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }  
	else if (nClass==CLASS_TYPE_HALFLING_WARSLINGER)
   {
		SetCustomToken(66104,"slinger");
		SetCustomToken(66105,"Slinger");
		SetCustomToken(66106,"a slinger");
		SetCustomToken(66107,"A slinger");
		SetCustomToken(66108,"slingers");
   }  
	else if (nClass==CLASS_TYPE_WEREWOLF)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }  
	else if (nClass==CLASS_TYPE_HOSPITALER)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }  
	else if (nClass==CLASS_TYPE_MASTER_OF_SHROUDS)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }  
	else if (nClass==CLASS_TYPE_MASTER_HARPER)
   {
		SetCustomToken(66104,"Harper");
		SetCustomToken(66105,"Harper");
		SetCustomToken(66106,"a Harper");
		SetCustomToken(66107,"A Harper");
		SetCustomToken(66108,"Harpers");
   }  
	else if (nClass==CLASS_TYPE_FRE_BERSERKER)
   {
		SetCustomToken(66104,"warrior");
		SetCustomToken(66105,"Warrior");
		SetCustomToken(66106,"a warrior");
		SetCustomToken(66107,"A warrior");
		SetCustomToken(66108,"warriors");
   }  
	else if (nClass==CLASS_TYPE_TEMPEST)
   {
		SetCustomToken(66104,"warrior");
		SetCustomToken(66105,"Warrior");
		SetCustomToken(66106,"a warrior");
		SetCustomToken(66107,"A warrior");
		SetCustomToken(66108,"warriors");
   }  
	else if (nClass==CLASS_TYPE_FOE_HUNTER)
   {
		SetCustomToken(66104,"warrior");
		SetCustomToken(66105,"Warrior");
		SetCustomToken(66106,"a warrior");
		SetCustomToken(66107,"A warrior");
		SetCustomToken(66108,"warriors");
   }  
	else if (nClass==CLASS_TYPE_PRC_EYE_OF_GRUUMSH)
   {
		SetCustomToken(66104,"warrior");
		SetCustomToken(66105,"Warrior");
		SetCustomToken(66106,"a warrior");
		SetCustomToken(66107,"A warrior");
		SetCustomToken(66108,"warriors");
   }  
	else if (nClass==CLASS_TYPE_ORC_WARLORD)
   {
		SetCustomToken(66104,"warrior");
		SetCustomToken(66105,"Warrior");
		SetCustomToken(66106,"a warrior");
		SetCustomToken(66107,"A warrior");
		SetCustomToken(66108,"warriors");
   }  
	else if (nClass==CLASS_TYPE_THRALL_OF_GRAZZT_A)
   {
		SetCustomToken(66104,"priest");
		SetCustomToken(66105,"Priest");
		SetCustomToken(66106,"a priest");
		SetCustomToken(66107,"A priest");
		SetCustomToken(66108,"priests");
   }  
	else if (nClass==CLASS_TYPE_NECROCARNATE)
   {
		SetCustomToken(66104,"necromancer");
		SetCustomToken(66105,"Necromancer");
		SetCustomToken(66106,"a necromancer");
		SetCustomToken(66107,"A necromancer");
		SetCustomToken(66108,"necromancers");
   }  
	else if (nClass==CLASS_TYPE_ELDRITCH_DISCIPLE)
   {
		SetCustomToken(66104,"warlock");
		SetCustomToken(66105,"Warlock");
		SetCustomToken(66106,"a warlock");
		SetCustomToken(66107,"A warlock");
		SetCustomToken(66108,"warlocks");
   }  
	else if (nClass==CLASS_TYPE_ELDRITCH_THEURGE)
   {
		SetCustomToken(66104,"warlock");
		SetCustomToken(66105,"Warlock");
		SetCustomToken(66106,"a warlock");
		SetCustomToken(66107,"A warlock");
		SetCustomToken(66108,"warlocks");
   }  
	else if (nClass==CLASS_TYPE_GHOST_FACED_KILLER)
   {
		SetCustomToken(66104,"warrior");
		SetCustomToken(66105,"Warrior");
		SetCustomToken(66106,"a warrior");
		SetCustomToken(66107,"A warrior");
		SetCustomToken(66108,"warriors");
   }  
	else if (nClass==CLASS_TYPE_DREAD_NECROMANCER)
   {
		SetCustomToken(66104,"necromancer");
		SetCustomToken(66105,"Necromancer");
		SetCustomToken(66106,"a necromancer");
		SetCustomToken(66107,"A necromancer");
		SetCustomToken(66108,"necromancers");
   }  
	else if (nClass==CLASS_TYPE_MYSTIC_THEURGE)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }  
	else if (nClass==CLASS_TYPE_ARCHIVIST)
   {
		SetCustomToken(66104,"scholar");
		SetCustomToken(66105,"Scholar");
		SetCustomToken(66106,"a scholar");
		SetCustomToken(66107,"A scholar");
		SetCustomToken(66108,"scholars");
   }  
	else if (nClass==CLASS_TYPE_DEEPSTONE_SENTINEL)
   {
		SetCustomToken(66104,"warrior");
		SetCustomToken(66105,"Warrior");
		SetCustomToken(66106,"a warrior");
		SetCustomToken(66107,"A warrior");
		SetCustomToken(66108,"warriors");
   }  
	else if (nClass==CLASS_TYPE_JADE_PHOENIX_MAGE)
   {
		SetCustomToken(66104,"mage");
		SetCustomToken(66105,"Mage");
		SetCustomToken(66106,"a mage");
		SetCustomToken(66107,"A mage");
		SetCustomToken(66108,"mages");
   }  
	else if (nClass==CLASS_TYPE_BLOODCLAW_MASTER)
   {
		SetCustomToken(66104,"warrior");
		SetCustomToken(66105,"Warrior");
		SetCustomToken(66106,"a warrior");
		SetCustomToken(66107,"A warrior");
		SetCustomToken(66108,"warriors");
   }  
	else if (nClass==CLASS_TYPE_RUBY_VINDICATOR)
   {
		SetCustomToken(66104,"warrior");
		SetCustomToken(66105,"Warrior");
		SetCustomToken(66106,"a warrior");
		SetCustomToken(66107,"A warrior");
		SetCustomToken(66108,"warriors");
   }  
	else if (nClass==CLASS_TYPE_MASTER_OF_NINE)
   {
		SetCustomToken(66104,"warrior");
		SetCustomToken(66105,"Warrior");
		SetCustomToken(66106,"a warrior");
		SetCustomToken(66107,"A warrior");
		SetCustomToken(66108,"warriors");
   }  
	else if (nClass==CLASS_TYPE_ETERNAL_BLADE)
   {
		SetCustomToken(66104,"warrior");
		SetCustomToken(66105,"Warrior");
		SetCustomToken(66106,"a warrior");
		SetCustomToken(66107,"A warrior");
		SetCustomToken(66108,"warriors");
   }  
	else if (nClass==CLASS_TYPE_SHADOW_SUN_NINJA)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }  
	else if (nClass==CLASS_TYPE_WITCHBORN_BINDER)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }  
	else if (nClass==CLASS_TYPE_BAELNORN)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }  
	else if (nClass==CLASS_TYPE_DISCIPLE_OF_MEPH)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }  
	else if (nClass==CLASS_TYPE_SOUL_EATER)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }  
	else if (nClass==CLASS_TYPE_HENSHIN_MYSTIC)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }  
	else if (nClass==CLASS_TYPE_DRUNKEN_MASTER)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }  
	else if (nClass==CLASS_TYPE_ENLIGHTENEDFIST)
   {
		SetCustomToken(66104,"monk");
		SetCustomToken(66105,"Monk");
		SetCustomToken(66106,"a monk");
		SetCustomToken(66107,"A monk");
		SetCustomToken(66108,"monks");
   } 
	else if (nClass==CLASS_TYPE_MORNINGLORD)
   {
		SetCustomToken(66104,"Morninglord");
		SetCustomToken(66105,"Morninglord");
		SetCustomToken(66106,"a Morninglord");
		SetCustomToken(66107,"A Morninglord");
		SetCustomToken(66108,"Morninglords");
   } 	
	else if (nClass==CLASS_TYPE_INCARNUM_BLADE)
   {
		SetCustomToken(66104,"warrior");
		SetCustomToken(66105,"Warrior");
		SetCustomToken(66106,"a warrior");
		SetCustomToken(66107,"A warrior");
		SetCustomToken(66108,"warriors");
   } 
	else if (nClass==CLASS_TYPE_SHAMAN)
   {
		SetCustomToken(66104,"shaman");
		SetCustomToken(66105,"shaman");
		SetCustomToken(66106,"a shaman");
		SetCustomToken(66107,"A shaman");
		SetCustomToken(66108,"shamans");
   } 	
   else if (nClass==CLASS_TYPE_PYROKINETICIST)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   } 	
   else if (nClass==CLASS_TYPE_SHADOWMIND)
   {
		SetCustomToken(66104,"mindbender");
		SetCustomToken(66105,"Mindbender");
		SetCustomToken(66106,"a mindbender");
		SetCustomToken(66107,"A mindbender");
		SetCustomToken(66108,"mindbenders");
   } 	
   else if (nClass==CLASS_TYPE_PSYCHIC_THEURGE)
   {
		SetCustomToken(66104,"mindbender");
		SetCustomToken(66105,"Mindbender");
		SetCustomToken(66106,"a mindbender");
		SetCustomToken(66107,"A mindbender");
		SetCustomToken(66108,"mindbenders");
   } 	
   else if (nClass==CLASS_TYPE_CEREBREMANCER)
   {
		SetCustomToken(66104,"mindbender");
		SetCustomToken(66105,"Mindbender");
		SetCustomToken(66106,"a mindbender");
		SetCustomToken(66107,"A mindbender");
		SetCustomToken(66108,"mindbenders");
   }
	else if (nClass==CLASS_TYPE_THRALLHERD)
   {
		SetCustomToken(66104,"mindbender");
		SetCustomToken(66105,"Mindbender");
		SetCustomToken(66106,"a mindbender");
		SetCustomToken(66107,"A mindbender");
		SetCustomToken(66108,"mindbenders");
   } 
	else if (nClass==CLASS_TYPE_FIST_OF_ZUOKEN)
   {
		SetCustomToken(66104,"monk");
		SetCustomToken(66105,"Monk");
		SetCustomToken(66106,"a monk");
		SetCustomToken(66107,"A monk");
		SetCustomToken(66108,"monks");
   } 
	else if (nClass==CLASS_TYPE_HAVOC_MAGE)
   {
		SetCustomToken(66104,"mage");
		SetCustomToken(66105,"Mage");
		SetCustomToken(66106,"a mage");
		SetCustomToken(66107,"A mage");
		SetCustomToken(66108,"mages");
   } 
	else if (nClass==CLASS_TYPE_CONTEMPLATIVE)
   {
		SetCustomToken(66104,"priest");
		SetCustomToken(66105,"Priest");
		SetCustomToken(66106,"a priest");
		SetCustomToken(66107,"A priest");
		SetCustomToken(66108,"priests");
   } 
	else if (nClass==CLASS_TYPE_RUNECASTER)
   {
		SetCustomToken(66104,"priest");
		SetCustomToken(66105,"Priest");
		SetCustomToken(66106,"a priest");
		SetCustomToken(66107,"A priest");
		SetCustomToken(66108,"priests");
   } 
	else if (nClass==CLASS_TYPE_WARCHIEF)
   {
		SetCustomToken(66104,"warrior");
		SetCustomToken(66105,"Warrior");
		SetCustomToken(66106,"a warrior");
		SetCustomToken(66107,"A warrior");
		SetCustomToken(66108,"warriors");
   } 
	else if (nClass==CLASS_TYPE_WARMIND)
   {
		SetCustomToken(66104,"mindbender");
		SetCustomToken(66105,"Mindbender");
		SetCustomToken(66106,"a mindbender");
		SetCustomToken(66107,"A mindbender");
		SetCustomToken(66108,"mindbenders");
   } 
	else if (nClass==CLASS_TYPE_IRONMIND)
   {
		SetCustomToken(66104,"mindbender");
		SetCustomToken(66105,"Mindbender");
		SetCustomToken(66106,"a mindbender");
		SetCustomToken(66107,"A mindbender");
		SetCustomToken(66108,"mindbenders");
   } 
	else if (nClass==CLASS_TYPE_SANCTIFIED_MIND)
   {
		SetCustomToken(66104,"mindbender");
		SetCustomToken(66105,"Mindbender");
		SetCustomToken(66106,"a mindbender");
		SetCustomToken(66107,"A mindbender");
		SetCustomToken(66108,"mindbenders");
   } 
	else if (nClass==CLASS_TYPE_SLAYER_OF_DOMIEL)
   {
		SetCustomToken(66104,"warrior");
		SetCustomToken(66105,"Warrior");
		SetCustomToken(66106,"a warrior");
		SetCustomToken(66107,"A warrior");
		SetCustomToken(66108,"warriors");
   } 
	else if (nClass==CLASS_TYPE_DISCIPLE_OF_ASMODEUS)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   } 
	else if (nClass==CLASS_TYPE_DIRGESINGER)
   {
		SetCustomToken(66104,"bard");
		SetCustomToken(66105,"Bard");
		SetCustomToken(66106,"a bard");
		SetCustomToken(66107,"A bard");
		SetCustomToken(66108,"bards");
   } 
	else if (nClass==CLASS_TYPE_SUEL_ARCHANAMACH)
   {
		SetCustomToken(66104,"spellblade");
		SetCustomToken(66105,"Spellblade");
		SetCustomToken(66106,"a spellblade");
		SetCustomToken(66107,"A spellblade");
		SetCustomToken(66108,"spellblades");
   } 
	else if (nClass==CLASS_TYPE_FAVOURED_SOUL)
   {
		SetCustomToken(66104,"priest");
		SetCustomToken(66105,"Priest");
		SetCustomToken(66106,"a priest");
		SetCustomToken(66107,"A priest");
		SetCustomToken(66108,"priests");
   } 
	else if (nClass==CLASS_TYPE_WAR_WIZARD_OF_CORMYR)
   {
		SetCustomToken(66104,"mage");
		SetCustomToken(66105,"Mage");
		SetCustomToken(66106,"a mage");
		SetCustomToken(66107,"A mage");
		SetCustomToken(66108,"mages");
   } 
	else if (nClass==CLASS_TYPE_SKULLCLAN_HUNTER)
   {
		SetCustomToken(66104,"priest");
		SetCustomToken(66105,"Priest");
		SetCustomToken(66106,"a priest");
		SetCustomToken(66107,"A priest");
		SetCustomToken(66108,"priests");
   } 
	else if (nClass==CLASS_TYPE_TRUENAMER)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   } 
	else if (nClass==CLASS_TYPE_MASTER_ALCHEMIST)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   } 
	else if (nClass==CLASS_TYPE_BEREFT)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   } 
	else if (nClass==CLASS_TYPE_BRIMSTONE_SPEAKER)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   } 
	else if (nClass==CLASS_TYPE_SHUGENJA)
   {
		SetCustomToken(66104,"mage");
		SetCustomToken(66105,"Mage");
		SetCustomToken(66106,"a mage");
		SetCustomToken(66107,"A mage");
		SetCustomToken(66108,"mages");
   } 
	else if (nClass==CLASS_TYPE_SOHEI)
   {
		SetCustomToken(66104,"warrior");
		SetCustomToken(66105,"Warrior");
		SetCustomToken(66106,"a warrior");
		SetCustomToken(66107,"A warrior");
		SetCustomToken(66108,"warriors");
   } 
	else if (nClass==CLASS_TYPE_CRUSADER)
   {
		SetCustomToken(66104,"warrior");
		SetCustomToken(66105,"Warrior");
		SetCustomToken(66106,"a warrior");
		SetCustomToken(66107,"A warrior");
		SetCustomToken(66108,"warriors");
   } 
	else if (nClass==CLASS_TYPE_SWORDSAGE)
   {
		SetCustomToken(66104,"warrior");
		SetCustomToken(66105,"Warrior");
		SetCustomToken(66106,"a warrior");
		SetCustomToken(66107,"A warrior");
		SetCustomToken(66108,"warriors");
   } 
	else if (nClass==CLASS_TYPE_WARBLADE)
   {
		SetCustomToken(66104,"warrior");
		SetCustomToken(66105,"Warrior");
		SetCustomToken(66106,"a warrior");
		SetCustomToken(66107,"A warrior");
		SetCustomToken(66108,"warriors");
   } 
	else if (nClass==CLASS_TYPE_WARMAGE)
   {
		SetCustomToken(66104,"mage");
		SetCustomToken(66105,"Mage");
		SetCustomToken(66106,"a mage");
		SetCustomToken(66107,"A mage");
		SetCustomToken(66108,"mages");
   } 
	else if (nClass==CLASS_TYPE_KNIGHT)
   {
		SetCustomToken(66104,"knight");
		SetCustomToken(66105,"Knight");
		SetCustomToken(66106,"a knight");
		SetCustomToken(66107,"A knight");
		SetCustomToken(66108,"knights");
   } 
	else if (nClass==CLASS_TYPE_FIST_DAL_QUOR)
   {
		SetCustomToken(66104,"monk");
		SetCustomToken(66105,"Monk");
		SetCustomToken(66106,"a monk");
		SetCustomToken(66107,"A monk");
		SetCustomToken(66108,"monks");
   }
	else if (nClass==CLASS_TYPE_HANDOTWM)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   } 
	else if (nClass==CLASS_TYPE_TALON_OF_TIAMAT)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   } 
	else if (nClass==CLASS_TYPE_DRAGON_DEVOTEE)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   } 
	else if (nClass==CLASS_TYPE_FROST_MAGE)
   {
		SetCustomToken(66104,"mage");
		SetCustomToken(66105,"Mage");
		SetCustomToken(66106,"a mage");
		SetCustomToken(66107,"A mage");
		SetCustomToken(66108,"mages");
   } 
	else if (nClass==CLASS_TYPE_WARFORGED_JUGGERNAUT)
   {
		SetCustomToken(66104,"warrior");
		SetCustomToken(66105,"Warrior");
		SetCustomToken(66106,"a warrior");
		SetCustomToken(66107,"A warrior");
		SetCustomToken(66108,"warriors");
   } 
	else if (nClass==CLASS_TYPE_BATTLESMITH)
   {
		SetCustomToken(66104,"warrior");
		SetCustomToken(66105,"Warrior");
		SetCustomToken(66106,"a warrior");
		SetCustomToken(66107,"A warrior");
		SetCustomToken(66108,"warriors");
   } 
	else if (nClass==CLASS_TYPE_NENTYAR_HUNTER)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   } 
	else if (nClass==CLASS_TYPE_BLIGHTER)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   } 
	else if (nClass==CLASS_TYPE_RAGE_MAGE)
   {
		SetCustomToken(66104,"mage");
		SetCustomToken(66105,"Mage");
		SetCustomToken(66106,"a mage");
		SetCustomToken(66107,"A mage");
		SetCustomToken(66108,"mages");
   } 
	else if (nClass==CLASS_TYPE_DRAGONHEART_MAGE)
   {
		SetCustomToken(66104,"mage");
		SetCustomToken(66105,"Mage");
		SetCustomToken(66106,"a mage");
		SetCustomToken(66107,"A mage");
		SetCustomToken(66108,"mages");
   } 
	else if (nClass==CLASS_TYPE_SWIFT_WING)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   } 
	else if (nClass==CLASS_TYPE_DIAMOND_DRAGON)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   } 
	else if (nClass==CLASS_TYPE_FROSTRAGER)
   {
    SetCustomToken(66104,"warlock");
    SetCustomToken(66105,"warlock");
    SetCustomToken(66106,"an warlock");
    SetCustomToken(66107,"An warlock");
    SetCustomToken(66108,"warlocks");
   }    
	else if (nClass==CLASS_TYPE_CRINTI_SHADOW_MARAUDER)
   {
		SetCustomToken(66104,"adventurer");
		SetCustomToken(66105,"Adventurer");
		SetCustomToken(66106,"an adventurer");
		SetCustomToken(66107,"An adventurer");
		SetCustomToken(66108,"adventurers");
   }  
	else if (nClass==CLASS_TYPE_SHADOW_THIEF_AMN)
   {
		SetCustomToken(66104,"rogue");
		SetCustomToken(66105,"Rogue");
		SetCustomToken(66106,"a rogue");
		SetCustomToken(66107,"A rogue");
		SetCustomToken(66108,"rogues");
   }  
	else
   {
    SetCustomToken(66104,"*unrecognized class*");
    SetCustomToken(66105,"*Unrecognized Class*");
    SetCustomToken(66106,"an *unrecognized class*");
    SetCustomToken(66107,"An *unrecognized class*");
    SetCustomToken(66108,"*unrecognized classes*");
   }
 }

void SetOddClass(object oAdventurer)
{
 int nRace=MyPRCGetRacialType(oAdventurer);
 int nClassBrb=GetLevelByClass(CLASS_TYPE_BARBARIAN,oAdventurer);
 int nClassBrd=GetLevelByClass(CLASS_TYPE_BARD,oAdventurer);
 int nClassDrd=GetLevelByClass(CLASS_TYPE_DRUID,oAdventurer);
 int nClassFtr=GetLevelByClass(CLASS_TYPE_FIGHTER,oAdventurer);
 int nClassMnk=GetLevelByClass(CLASS_TYPE_MONK,oAdventurer);
 int nClassPal=GetLevelByClass(CLASS_TYPE_PALADIN,oAdventurer);
 int nClassRng=GetLevelByClass(CLASS_TYPE_RANGER,oAdventurer);
 int nClassRog=GetLevelByClass(CLASS_TYPE_ROGUE,oAdventurer);
 int nClassArc=GetLevelByClass(CLASS_TYPE_SORCERER,oAdventurer)+GetLevelByClass(CLASS_TYPE_WIZARD,oAdventurer);

 if (nRace==RACIAL_TYPE_DWARF)
  {
   if (nClassDrd >= 2)
    {
     SetLocalInt(oAdventurer,"ODDCLASS",TRUE);
     SetCustomToken(66109,"druid");
    }

   else if (nClassMnk >= 2)
    {
     SetLocalInt(oAdventurer,"ODDCLASS",TRUE);
     SetCustomToken(66109,"monk");
    }

   else if (nClassRng >= 2)
    {
     SetLocalInt(oAdventurer,"ODDCLASS",TRUE);
     SetCustomToken(66109,"ranger");
    }

   else if (nClassArc >= 2)
    {
     SetLocalInt(oAdventurer,"ODDCLASS",TRUE);
     SetCustomToken(66109,"mage");
    }

   else if (nClassBrd >= 2)
    {
     SetLocalInt(oAdventurer,"ODDCLASS",TRUE);
     SetCustomToken(66109,"bard");
    }
  }

 else if (nRace==RACIAL_TYPE_ELF)
  {
   if (nClassBrb >= 2)
    {
     SetLocalInt(oAdventurer,"ODDCLASS",TRUE);
     SetCustomToken(66109,"barbarian");
    }

   else if (nClassMnk >= 2)
    {
     SetLocalInt(oAdventurer,"ODDCLASS",TRUE);
     SetCustomToken(66109,"monk");
    }

   else if (nClassPal >= 2)
    {
     SetLocalInt(oAdventurer,"ODDCLASS",TRUE);
     SetCustomToken(66109,"paladin");
    }
  }

 else if (nRace==RACIAL_TYPE_HALFLING)
  {
   if (nClassBrb+nClassFtr+nClassPal+nClassRng >= 2 && nClassRog < 1)
    {
     SetLocalInt(oAdventurer,"ODDCLASS",TRUE);
     SetCustomToken(66109,"warrior");
    }

   else if (nClassDrd >= 2)
    {
     SetLocalInt(oAdventurer,"ODDCLASS",TRUE);
     SetCustomToken(66109,"druid");
    }
  }

 else if (nRace==RACIAL_TYPE_HALFORC)
  {
   if (nClassArc >= 2)
    {
     SetLocalInt(oAdventurer,"ODDCLASS",TRUE);
     SetCustomToken(66109,"mage");
    }

   else if (nClassDrd >= 2)
    {
     SetLocalInt(oAdventurer,"ODDCLASS",TRUE);
     SetCustomToken(66109,"druid");
    }

   else if (nClassMnk >= 2)
    {
     SetLocalInt(oAdventurer,"ODDCLASS",TRUE);
     SetCustomToken(66109,"monk");
    }

   else if (nClassPal >= 2)
    {
     SetLocalInt(oAdventurer,"ODDCLASS",TRUE);
     SetCustomToken(66109,"paladin");
    }

   else if (nClassRng >= 2 && nClassBrb < 1)
    {
     SetLocalInt(oAdventurer,"ODDCLASS",TRUE);
     SetCustomToken(66109,"ranger");
    }

   else if (nClassBrd >= 2)
    {
     SetLocalInt(oAdventurer,"ODDCLASS",TRUE);
     SetCustomToken(66109,"bard");
    }
  }

 else if (nRace==RACIAL_TYPE_GNOME)
  {
   if (nClassBrb+nClassFtr+nClassPal+nClassRng >= 2 && nClassArc < 1 && nClassRog < 1)
    {
     SetLocalInt(oAdventurer,"ODDCLASS",TRUE);
     SetCustomToken(66109,"warrior");
    }

   else if (nClassMnk >= 2)
    {
     SetLocalInt(oAdventurer,"ODDCLASS",TRUE);
     SetCustomToken(66109,"monk");
    }

   else if (nClassPal >= 2)
    {
     SetLocalInt(oAdventurer,"ODDCLASS",TRUE);
     SetCustomToken(66109,"paladin");
    }

   else if (nClassDrd >= 2)
    {
     SetLocalInt(oAdventurer,"ODDCLASS",TRUE);
     SetCustomToken(66109,"druid");
    }
  }
}

void MakeIndestructible(object oRock)
 {
  effect eSlash=ExtraordinaryEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_SLASHING,100));
  effect ePierce=ExtraordinaryEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_PIERCING,100));
  effect eBludgeon=ExtraordinaryEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_BLUDGEONING,100));
  effect eDivine=ExtraordinaryEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_DIVINE,100));
  effect eAcid=ExtraordinaryEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_ACID,100));
  effect eCold=ExtraordinaryEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_COLD,100));
  effect eElectrical=ExtraordinaryEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_ELECTRICAL,100));
  effect eFire=ExtraordinaryEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_FIRE,100));
  effect eMagical=ExtraordinaryEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_MAGICAL,100));
  effect eNegative=ExtraordinaryEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_NEGATIVE,100));
  effect ePositive=ExtraordinaryEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_POSITIVE,100));
  effect eSonic=ExtraordinaryEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_SONIC,100));



  ApplyEffectToObject(DURATION_TYPE_PERMANENT,eSlash,oRock);
  ApplyEffectToObject(DURATION_TYPE_PERMANENT,ePierce,oRock);
  ApplyEffectToObject(DURATION_TYPE_PERMANENT,eBludgeon,oRock);
  ApplyEffectToObject(DURATION_TYPE_PERMANENT,eDivine,oRock);
  ApplyEffectToObject(DURATION_TYPE_PERMANENT,eAcid,oRock);
  ApplyEffectToObject(DURATION_TYPE_PERMANENT,eCold,oRock);
  ApplyEffectToObject(DURATION_TYPE_PERMANENT,eElectrical,oRock);
  ApplyEffectToObject(DURATION_TYPE_PERMANENT,eFire,oRock);
  ApplyEffectToObject(DURATION_TYPE_PERMANENT,eMagical,oRock);
  ApplyEffectToObject(DURATION_TYPE_PERMANENT,eNegative,oRock);
  ApplyEffectToObject(DURATION_TYPE_PERMANENT,ePositive,oRock);
  ApplyEffectToObject(DURATION_TYPE_PERMANENT,eSonic,oRock);
 }

//void main() {}
