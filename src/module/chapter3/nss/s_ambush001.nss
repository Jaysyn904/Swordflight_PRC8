void ApplyRestPenalty(object oVictim)
{
 effect ePenA=ExtraordinaryEffect(EffectACDecrease(1));
 effect ePenB=ExtraordinaryEffect(EffectAttackDecrease(1));
 effect ePenC=ExtraordinaryEffect(EffectSavingThrowDecrease(SAVING_THROW_ALL,1));
 effect eSlow=ExtraordinaryEffect(EffectSlow());

 if (!GetHasFeat(FEAT_IMMUNITY_TO_SLEEP,oVictim))
  {
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenA,oVictim,20.0);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenB,oVictim,20.0);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenC,oVictim,20.0);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eSlow,oVictim,40.0);
  }
}

void main()
{
 string sArea=GetLocalString(GetModule(),"AMBUSHAREA");
 string sAreaID=GetStringRight(sArea,3);
 location lPC=GetLocalLocation(GetModule(),"PCLOC");
 object oPC=GetNearestCreatureToLocation(CREATURE_TYPE_PLAYER_CHAR,PLAYER_CHAR_IS_PC,lPC);
 int nLevel=GetHitDice(oPC);
 int nSpawn;
 int nRndA=d2();
 int nRndB=d3();
 int nRndC=d4();
 int nRndD=d2(3);

 if (GetStringLeft(sArea,13)=="ar_pirateisle")
  {
   for (nSpawn=1; nSpawn <=nRndB; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"minotaur001",lPC);
    }

   for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"minotaur002",lPC);
    }

   CreateObject(OBJECT_TYPE_CREATURE,"minotaur003",lPC);
   CreateObject(OBJECT_TYPE_CREATURE,"minotaur004",lPC);

   FloatingTextStringOnCreature("The heavy tread of an approaching minotaur patrol awakens you just in time to dodge a mighty blow.",oPC);
   ApplyRestPenalty(oPC);
  }

 else if (sArea=="ar_zcave001" || sArea=="ar_zcave004" || sArea=="ar_fcave001")
  {
   switch (nRndA)
    {
     case 1:

     for (nSpawn=1; nSpawn <=nRndC; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"rustmonster001",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"rustmonster002",lPC);
      }

     FloatingTextStringOnCreature("You awake to find Rust Monsters swarming around you.",oPC);
     ApplyRestPenalty(oPC);
     break;

     case 2:

     for (nSpawn=1; nSpawn <=nRndC; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"basilisk001",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"basilisk002",lPC);
      }

     FloatingTextStringOnCreature("As you start awake, you see the deadly glowing eyes of a basilisk before you.",oPC);
     ApplyRestPenalty(oPC);
     break;
    }
  }

 else if (sArea=="ar_zcave002" || sArea=="ar_zcave003")
  {
   if (nRndB==1)
    {
     for (nSpawn=1; nSpawn <= nRndD; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"hookhorror001",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndA+1; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"grayrend001",lPC);
      }

     FloatingTextStringOnCreature("You awaken to find various strange beasts of the Underdark ready to start clawing you apart.",oPC);
    }

   else
    {
     for (nSpawn=1; nSpawn <= nRndC+1; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"umberhulk001",lPC);
      }

     FloatingTextStringOnCreature("You awaken to find an Umber Hulk towering over you, ready to start clawing you apart.",oPC);
    }

   ApplyRestPenalty(oPC);
  }

 else if (sArea=="ar_tcave001")
  {
   for (nSpawn=1; nSpawn < nRndC; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"troll001",lPC);
    }

   for (nSpawn=1; nSpawn < nRndB; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"troll002",lPC);
    }

   for (nSpawn=1; nSpawn < nRndA; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"troll003",lPC);
    }

   FloatingTextStringOnCreature("As you awaken you see a voracious troll charging at you.",oPC);
   ApplyRestPenalty(oPC);
  }

 else if (GetStringLeft(sArea,9)=="ar_dhallb")
  {
   for (nSpawn=1; nSpawn <=nRndA; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"yuanti004",lPC);
    }

   for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"yuanti005",lPC);
    }

   for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"yuanti008",lPC);
    }

   switch (nRndB)
    {
     case 1:
     CreateObject(OBJECT_TYPE_CREATURE,"yuanti001",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"yuanti001",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"yuanti002",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"yuanti003",lPC);
     break;

     case 2:
     CreateObject(OBJECT_TYPE_CREATURE,"yuanti006",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"yuanti007",lPC);
     break;

     case 3:
     CreateObject(OBJECT_TYPE_CREATURE,"yuanti006",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"yuanti007",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"yuanti009",lPC);
     break;
    }

   FloatingTextStringOnCreature("A Yuan-ti patrol interrupts your rest.",oPC);
  }

 else if (sArea=="ar_nrcave005" || sArea=="ar_nrcave006")
  {
   for (nSpawn=1; nSpawn <= nRndC; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"skeldevour001",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndC; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"wraith001",lPC);
      }

     FloatingTextStringOnCreature("You awake just in time to meet an attack by undead horrors.",oPC);
     ApplyRestPenalty(oPC);
  }

 else if (GetStringLeft(sArea,12)=="ar_northroad" || GetStringLeft(sArea,9)=="ar_nrcave")
  {
   if (d2()==1)
    CreateObject(OBJECT_TYPE_CREATURE,"ettin001",lPC);

   if (d3()==1)
    {
     for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"orc005",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"orc006",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"orc007",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"ogre001",lPC);
      }

     CreateObject(OBJECT_TYPE_CREATURE,"ogre002",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"orc008",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"orc010",lPC);
    }

   else
    {
     for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"orc001",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"orc002",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"ogre001",lPC);
      }

     CreateObject(OBJECT_TYPE_CREATURE,"orc003",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"orc004",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"orc009",lPC);
    }

  FloatingTextStringOnCreature("You are awakened by the battle cries of a band of orc raiders.",oPC);
  ApplyRestPenalty(oPC);
 }

 else if (GetStringLeft(sArea,11)=="ar_nrforest")
  {
   switch (d3())
    {
     case 1:

     for (nSpawn=1; nSpawn <= nRndC; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"gnoll001",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndC; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"gnoll002",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"gnoll005",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"gnoll006",lPC);
      }

     CreateObject(OBJECT_TYPE_CREATURE,"gnoll003",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"gnoll004",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"gnoll007",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"gnoll008",lPC);

     FloatingTextStringOnCreature("You are awakened by the excited cries of a gnoll patrol, eager to cut into you.",oPC);
     ApplyRestPenalty(oPC);
     break;

     case 2:

     for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"wyvern001",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndC; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"wyvern002",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"wyvern003",lPC);
      }

     FloatingTextStringOnCreature("You are awakened by the roars of a flight of wyverns descending on you.",oPC);
     ApplyRestPenalty(oPC);
     break;

     case 3:

     for (nSpawn=1; nSpawn <= nRndD; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"spiderphase001",lPC);
      }

     FloatingTextStringOnCreature("You awake to find yourself staring into the hideous visage of a monstrous spider.",oPC);
     ApplyRestPenalty(oPC);
     break;
    }
  }

 else if (GetStringLeft(sArea,11)=="ar_eastroad" || GetStringLeft(sArea,10)=="ar_gobcave")
  {
   if (d3()==1)
    {
     for (nSpawn=1; nSpawn <= nRndC; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"goblin006",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndC; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"goblin007",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"goblin008",lPC);
      }

     CreateObject(OBJECT_TYPE_CREATURE,"goblin009",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"goblin010",lPC);
    }

   else
    {
     for (nSpawn=1; nSpawn <= nRndC; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"goblin001",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndC; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"goblin002",lPC);
      }

     CreateObject(OBJECT_TYPE_CREATURE,"goblin003",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"goblin004",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"goblin005",lPC);
    }

   FloatingTextStringOnCreature("You are awakened by the hate-filled shrieks of a band of goblin raiders.",oPC);
   ApplyRestPenalty(oPC);
  }

 else if (GetStringLeft(sArea,9)=="ar_bandit" || sArea=="ar_ercave002")
  {
   for (nSpawn=1; nSpawn <=nRndB; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"bandit001",lPC);
    }

   for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"bandit002",lPC);
    }

   for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"bandit007",lPC);
    }

   switch (nRndC)
    {
     case 1:
     CreateObject(OBJECT_TYPE_CREATURE,"bandit004",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"bandit005",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"bandit006",lPC);
     break;

     case 2:
     CreateObject(OBJECT_TYPE_CREATURE,"bandit004",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"bandit005",lPC);
     break;

     case 3:
     CreateObject(OBJECT_TYPE_CREATURE,"bandit004",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"bandit006",lPC);
     break;

     case 4:
     CreateObject(OBJECT_TYPE_CREATURE,"bandit005",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"bandit006",lPC);
     break;
    }

   CreateObject(OBJECT_TYPE_CREATURE,"bandit003",lPC);
   FloatingTextStringOnCreature("A bandit patrol interrupts your rest.",oPC);
  }

 else if (sArea=="ar_ercave001")
  {
   switch (nRndA)
    {
     case 1:

     for (nSpawn=1; nSpawn < nRndD; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"displacer001",lPC);
      }

     FloatingTextStringOnCreature("You are awakened by the growl of a displacer beast.",oPC);
     ApplyRestPenalty(oPC);
     break;

     case 2:

     for (nSpawn=1; nSpawn < nRndC; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"troll001",lPC);
      }

     for (nSpawn=1; nSpawn < nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"troll002",lPC);
      }

     for (nSpawn=1; nSpawn < nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"troll003",lPC);
      }


     FloatingTextStringOnCreature("As you awaken you see a voracious troll charging at you.",oPC);
     ApplyRestPenalty(oPC);
     break;
    }
  }

}
