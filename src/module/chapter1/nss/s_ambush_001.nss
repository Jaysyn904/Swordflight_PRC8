void ApplyRestPenalty(object oVictim)
{
 effect ePenA=ExtraordinaryEffect(EffectACDecrease(1));
 effect ePenB=ExtraordinaryEffect(EffectAttackDecrease(1));
 effect ePenC=ExtraordinaryEffect(EffectSavingThrowDecrease(SAVING_THROW_ALL,1));
 effect eSlow=ExtraordinaryEffect(EffectSlow());

 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenA,oVictim,30.0);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenB,oVictim,30.0);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenC,oVictim,30.0);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eSlow,oVictim,30.0);
}

void main()
{
 string sArea=GetLocalString(GetModule(),"AMBUSHAREA");
 string sAreaID=GetStringRight(sArea,3);
 location lPC=GetLocalLocation(GetModule(),"PCLOC");
 object oPC=GetNearestCreatureToLocation(CREATURE_TYPE_PLAYER_CHAR,PLAYER_CHAR_IS_PC,lPC);
 int nLevel=GetHitDice(oPC);
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_ruins");

 int nSpawn;
 int nRnda=d2();
 int nRndb=d3();

 if (sArea=="caravan001" || sArea=="bandit001" || sArea=="desertpath001"
     || sArea=="desertroute001")
  {
   if (nLevel < 4)
    {
     for (nSpawn=1; nSpawn <= nRndb; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"btlfire001",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndb; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"btlfire002",lPC);
      }
     }

    else
     {
      for (nSpawn=1; nSpawn <= nRnda; nSpawn++)
       {
        CreateObject(OBJECT_TYPE_CREATURE,"btlfire001",lPC);
       }

      for (nSpawn=1; nSpawn <= nRnda; nSpawn++)
       {
        CreateObject(OBJECT_TYPE_CREATURE,"btlfire002",lPC);
       }

      for (nSpawn=1; nSpawn <= nRnda; nSpawn++)
       {
        CreateObject(OBJECT_TYPE_CREATURE,"btlfire003",lPC);
       }
     }

   FloatingTextStringOnCreature("You wake suddenly to find beetles crawling on you.",oPC);
   ApplyRestPenalty(oPC);
  }

 if (sArea=="bandit002" || sArea=="bandit003" || sArea=="bandit004")
  {

   for (nSpawn=1; nSpawn <= 1+nRnda; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"bandit001",lPC);
    }

   CreateObject(OBJECT_TYPE_CREATURE,"bandit002",lPC);

   if (nLevel > 4)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"bandit004",lPC);
    }

   FloatingTextStringOnCreature("A roving party of bandits comes upon you as you are sleeping.",oPC);
   ApplyRestPenalty(oPC);
  }

 if (sArea=="spidercave001")
  {
   for (nSpawn=1; nSpawn <= nRndb; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"spidgiant001",lPC);
    }

   if (nLevel > 4)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"spidswrd001",lPC);
    }

   FloatingTextStringOnCreature("You start awake, to find yourself staring into the hideous visage of a giant spider.",oPC);
   ApplyRestPenalty(oPC);
  }

 if (sArea=="desertruin"+sAreaID)
  {
   switch (nRnda)
    {
     case 1:
      CreateObject(OBJECT_TYPE_CREATURE,"skeleton001",lPC);
      CreateObject(OBJECT_TYPE_CREATURE,"skeleton002",lPC);
      CreateObject(OBJECT_TYPE_CREATURE,"skeleton003",lPC);
      CreateObject(OBJECT_TYPE_CREATURE,"skeleton004",lPC);
      CreateObject(OBJECT_TYPE_CREATURE,"skelmage001",lPC);

      if (nJournal >= 7)
       {
        CreateObject(OBJECT_TYPE_CREATURE,"spectralrogue001",lPC);
       }

      FloatingTextStringOnCreature("Awakened by the creaking of animated bones, you open your eyes to see a skull grinning at you.",oPC);
      ApplyRestPenalty(oPC);
     break;

     case 2:

      for (nSpawn=1; nSpawn <= 1+nRnda; nSpawn++)
       {
        CreateObject(OBJECT_TYPE_CREATURE,"ghoul001",lPC);
       }

      CreateObject(OBJECT_TYPE_CREATURE,"ghast001",lPC);

      if (nJournal >= 7)
       {
        CreateObject(OBJECT_TYPE_CREATURE,"spectralsorc001",lPC);
       }

      FloatingTextStringOnCreature("You awake just in time to prevent a slavering ghoul from taking a bite out of you.",oPC);
      ApplyRestPenalty(oPC);
     break;
    }
  }

 if (sArea=="fardesert001") //|| sArea=="asabicave001")
  {

   for (nSpawn=1; nSpawn <= nRnda; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"asabi001",lPC);
    }

   for (nSpawn=1; nSpawn <= nRnda; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"asabi002",lPC);
    }

   CreateObject(OBJECT_TYPE_CREATURE,"asabi003",lPC);
   CreateObject(OBJECT_TYPE_CREATURE,"asabi004",lPC);
   FloatingTextStringOnCreature("You are awakened by the weird howls of enraged Asabi.",oPC);
   ApplyRestPenalty(oPC);
  }
}
