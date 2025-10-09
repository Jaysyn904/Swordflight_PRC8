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
 int nRndD=d3(3);

 if (sArea=="xdarkclmprt101" || sArea=="xdarkclmprt102" || sArea=="xdarkclmprt103")
  {
   for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"ghoul001",lPC);
    }

   if (nLevel > 9)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"ghast002",lPC);
    }

   if (nLevel > 8)
    {
     for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"ghast001",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"ghoul002",lPC);
      }
    }

   else
    {
     CreateObject(OBJECT_TYPE_CREATURE,"ghast001",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"ghoul002",lPC);
    }

   FloatingTextStringOnCreature("You awake just in time to prevent a slavering ghoul from taking a bite out of you.",oPC);
   ApplyRestPenalty(oPC);
  }

 else if (sArea=="xdarkclmprt501" || sArea=="xdarkclmprt503")
  {
   for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"mummy001",lPC);
    }

   CreateObject(OBJECT_TYPE_CREATURE,"mummy002",lPC);

   if (nLevel > 8)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"mummy004",lPC);
    }

   if (nLevel > 9)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"mummy003",lPC);
    }

   FloatingTextStringOnCreature("You start awake just in time to jump back from the foul touch of a mummy.",oPC);
   ApplyRestPenalty(oPC);
  }

 else if (GetStringLeft(sArea,10)=="darkclmprt")
  {
   switch (d2())
    {
     case 1:

     for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"hookhorror001",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"hookhorror002",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"hookhorror003",lPC);
      }

     if (nLevel > 9)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"hookhorror004",lPC);
      }

     if (nLevel > 13)
      {
       for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
        {
         CreateObject(OBJECT_TYPE_CREATURE,"hookhorror005",lPC);
        }
      }

     FloatingTextStringOnCreature("You awake just in time to roll out of the way of a blow from the vicious claw of a hook horror.",oPC);
     break;

     case 2:

     if (GetLocalInt(GetArea(oPC),"DARKCAVE")==TRUE)
      {
       if (nLevel < 8)
        {
         for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
          {
           CreateObject(OBJECT_TYPE_CREATURE,"stinger001",lPC);
          }

         for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
          {
           CreateObject(OBJECT_TYPE_CREATURE,"stinger002",lPC);
          }
        }

       else
        {
         for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
          {
           CreateObject(OBJECT_TYPE_CREATURE,"stinger004",lPC);
          }

         for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
          {
           CreateObject(OBJECT_TYPE_CREATURE,"stinger005",lPC);
          }
        }

       if (nLevel < 9)
        {
         CreateObject(OBJECT_TYPE_CREATURE,"stinger003",lPC);
        }

       else if (nLevel < 11)
        {
         CreateObject(OBJECT_TYPE_CREATURE,"stinger003",lPC);
         CreateObject(OBJECT_TYPE_CREATURE,"stinger006",lPC);
        }

       else if (nLevel < 13)
        {
         CreateObject(OBJECT_TYPE_CREATURE,"stinger003",lPC);
         CreateObject(OBJECT_TYPE_CREATURE,"stinger006",lPC);
         CreateObject(OBJECT_TYPE_CREATURE,"stinger007",lPC);
        }

       else
        {
         CreateObject(OBJECT_TYPE_CREATURE,"stinger007",lPC);
         CreateObject(OBJECT_TYPE_CREATURE,"stinger008",lPC);
         CreateObject(OBJECT_TYPE_CREATURE,"stinger009",lPC);
         CreateObject(OBJECT_TYPE_CREATURE,"stinger010",lPC);
        }

       FloatingTextStringOnCreature("A roving party of stingers comes upon you as you are sleeping.",oPC);
      }

     else
      {
       for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
        {
         CreateObject(OBJECT_TYPE_CREATURE,"kobold001",lPC);
        }

       for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
        {
         CreateObject(OBJECT_TYPE_CREATURE,"kobold002",lPC);
        }

       CreateObject(OBJECT_TYPE_CREATURE,"kobold008",lPC);

       if (nLevel > 7)
        {
         CreateObject(OBJECT_TYPE_CREATURE,"kobold003",lPC);
        }

       if (nLevel > 8)
        {
         CreateObject(OBJECT_TYPE_CREATURE,"kobold006",lPC);
        }

       if (nLevel > 9)
        {
         CreateObject(OBJECT_TYPE_CREATURE,"kobold004",lPC);
        }

       if (nLevel > 10)
        {
         CreateObject(OBJECT_TYPE_CREATURE,"kobold009",lPC);
        }

       if (nLevel > 13)
        {
         for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
          {
           CreateObject(OBJECT_TYPE_CREATURE,"kobold009",lPC);
          }
        }

       FloatingTextStringOnCreature("A roving party of kobolds comes upon you as you are sleeping.",oPC);
      }
     break;
    }

   ApplyRestPenalty(oPC);
  }

 else if (sArea=="ambushzone006" || GetStringLeft(sArea,9)=="mirforest")
  {
   for (nSpawn=1; nSpawn <= nRndC; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"goblin001",lPC);
    }

   for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"hobgoblin001",lPC);
    }

   for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"bugbear001",lPC);
    }

   CreateObject(OBJECT_TYPE_CREATURE,"goblin002",lPC);
   CreateObject(OBJECT_TYPE_CREATURE,"goblin003",lPC);

   switch(d4())
    {
     case 1:
     CreateObject(OBJECT_TYPE_CREATURE,"goblin004",lPC);
     break;

     case 2:
     CreateObject(OBJECT_TYPE_CREATURE,"hobgoblin002",lPC);
     break;

     case 3:
     CreateObject(OBJECT_TYPE_CREATURE,"bugbear003",lPC);
     break;

     case 4:
     CreateObject(OBJECT_TYPE_CREATURE,"goblin004",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"hobgoblin002",lPC);
     break;
    }

   if (nLevel > 11)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"bugbear002",lPC);
    }

   if (nLevel > 12)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"hobgoblin003",lPC);
    }

   FloatingTextStringOnCreature("A roving party of goblins comes upon you as you are sleeping.",oPC);
   ApplyRestPenalty(oPC);
  }

 else if (GetStringLeft(sArea,6)=="orcmtn")
  {
   for (nSpawn=1; nSpawn <= nRndC; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"blzorc001",lPC);
    }

   for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"blzorc002",lPC);
    }

   for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"blzorc003",lPC);
    }

   CreateObject(OBJECT_TYPE_CREATURE,"blzorc004",lPC);
   CreateObject(OBJECT_TYPE_CREATURE,"blzorc005",lPC);

   if (nLevel > 12)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"blzorc006",lPC);
    }

   if (nLevel > 13)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"ogre001",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"ogre002",lPC);
    }

   if (nLevel > 14)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"ogre003",lPC);
    }

   FloatingTextStringOnCreature("A roving party of orcs comes upon you as you are sleeping.",oPC);
   ApplyRestPenalty(oPC);
  }

 else if (GetStringLeft(sArea,13)=="desertdungeon")
  {
   for (nSpawn=1; nSpawn <= nRndC; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"golflesh001",lPC);
    }

   for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"golembone001",lPC);
    }

   for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"golemclay001",lPC);
    }

   CreateObject(OBJECT_TYPE_CREATURE,"golemstone001",lPC);

   FloatingTextStringOnCreature("The heavy tread of approaching golems awakens you.",oPC);
   ApplyRestPenalty(oPC);
  }

 else if (GetStringLeft(sArea,11)=="calimdesert")
  {
   switch (d2())
    {
     case 1:

     for (nSpawn=1; nSpawn <= nRndD; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"troll003",lPC);
      }

     FloatingTextStringOnCreature("You awake to see the claws of a troll about to tear into you.",oPC);
     break;

     case 2:

     for (nSpawn=1; nSpawn <= nRndD; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"btlfire004",lPC);
      }

     FloatingTextStringOnCreature("You wake suddenly to find a mass of beetles crawling on you.",oPC);
     break;
    }

   ApplyRestPenalty(oPC);
  }

 else if (GetStringLeft(sArea,11)=="spiderswamp")
  {
   switch (d2())
    {
     case 1:

     for (nSpawn=1; nSpawn <= nRndC; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"spider002",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"ettercap001",lPC);
      }


     FloatingTextStringOnCreature("You start awake, to find yourself staring into the hideous visage of a giant spider.",oPC);
     break;

     case 2:

     for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"lizardman001",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"lizardman002",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"lizardman005",lPC);
      }

     CreateObject(OBJECT_TYPE_CREATURE,"lizardman003",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"lizardman004",lPC);
     FloatingTextStringOnCreature("You are awakened by the battle cries of lizardmen charging upon you.",oPC);
     break;
    }

   ApplyRestPenalty(oPC);
  }

 else if (sArea=="ratcenter001")
  {
   for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"wererat001",lPC);
   }

   for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"wererat004",lPC);
    }

   for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"wererat005",lPC);
    }

   switch (d2())
    {
     case 1:
     CreateObject(OBJECT_TYPE_CREATURE,"wererat009",lPC);
     break;

     case 2:
     CreateObject(OBJECT_TYPE_CREATURE,"wererat010",lPC);
     break;
    }

   CreateObject(OBJECT_TYPE_CREATURE,"wererat006",lPC);
   CreateObject(OBJECT_TYPE_CREATURE,"wererat009",lPC);
   CreateObject(OBJECT_TYPE_CREATURE,"wererat010",lPC);
   FloatingTextStringOnCreature("A band of wererats returns to their camp to find you occupying it.",oPC);
   ApplyRestPenalty(oPC);
  }

  /*
   FloatingTextStringOnCreature("You wake suddenly to find a mass of beetles crawling on you.",oPC);
   FloatingTextStringOnCreature("A roving party of bandits comes upon you as you are sleeping.",oPC);
   FloatingTextStringOnCreature("You start awake, to find yourself staring into the hideous visage of a giant spider.",oPC);
   FloatingTextStringOnCreature("Awakened by the creaking of animated bones, you open your eyes to see a skull grinning at you.",oPC);
   FloatingTextStringOnCreature("You awake just in time to prevent a slavering ghoul from taking a bite out of you.",oPC);
   FloatingTextStringOnCreature("You are awakened by the weird howls of enraged Asabi.",oPC);
*/
}
