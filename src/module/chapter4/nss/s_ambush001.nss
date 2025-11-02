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
 int nRndE=d20();

 if (GetStringLeft(sArea,8)=="ar_cavea")
  {
   if (d3()==3)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"elemair002",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"elemair002",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"elemearth002",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"elemearth002",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"elemfire002",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"elemfire002",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"elemwater002",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"elemwater002",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"elemair003",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"elemearth003",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"elemfire003",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"elemwater003",lPC);

     switch (d4())
      {
       case 1:
       CreateObject(OBJECT_TYPE_CREATURE,"elemair004",lPC);
       break;

       case 2:
       CreateObject(OBJECT_TYPE_CREATURE,"elemearth004",lPC);
       break;

       case 3:
       CreateObject(OBJECT_TYPE_CREATURE,"elemfire004",lPC);
       break;

       case 4:
       CreateObject(OBJECT_TYPE_CREATURE,"elemwater004",lPC);
       break;
      }

     if (nLevel > 27)
      {
       switch (d4())
        {
         case 1:
         CreateObject(OBJECT_TYPE_CREATURE,"elemair005",lPC);
         break;

         case 2:
         CreateObject(OBJECT_TYPE_CREATURE,"elemearth005",lPC);
         break;

         case 3:
         CreateObject(OBJECT_TYPE_CREATURE,"elemfire005",lPC);
         break;

         case 4:
         CreateObject(OBJECT_TYPE_CREATURE,"elemwater005",lPC);
         break;
        }
      }

     FloatingTextStringOnCreature("You awaken to find a mass of Elementals advancing on you.",oPC);
    }

   else
    {
     for (nSpawn=1; nSpawn <= nRndB+1; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"umberhulk001",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"umberhulk002",lPC);
      }

     if (nLevel > 27)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"umberhulk003",lPC);
      }

     FloatingTextStringOnCreature("You awaken to find an Umber Hulk towering over you, ready to start clawing you apart.",oPC);
    }

   ApplyRestPenalty(oPC);
  }

 if (GetStringLeft(sArea,9)=="ar_udarka")
  {
   if (d2()==2 || GetStringRight(sArea,3)=="101")
    {
     for (nSpawn=1; nSpawn <=nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"drider001",lPC);
      }

     for (nSpawn=1; nSpawn <=nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"drider002",lPC);
      }


     CreateObject(OBJECT_TYPE_CREATURE,"drider003",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"drider004",lPC);

     if (nLevel > 27)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"drider005",lPC);
       CreateObject(OBJECT_TYPE_CREATURE,"drider006",lPC);
      }

     FloatingTextStringOnCreature("You are awakened by driders shrieking with hatred and hunger for your blood.",oPC);
    }

  else
   {
     for (nSpawn=1; nSpawn <=nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"kuotoa001",lPC);
      }

     for (nSpawn=1; nSpawn <=nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"kuotoa002",lPC);
      }

     for (nSpawn=1; nSpawn <=nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"kuotoa003",lPC);
      }


     CreateObject(OBJECT_TYPE_CREATURE,"kuotoa004",lPC);

     if (nLevel > 27)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"kuotoa005",lPC);

       if (d2()==2)
        CreateObject(OBJECT_TYPE_CREATURE,"kuotoa007",lPC);
      }

     FloatingTextStringOnCreature("Patrolling Kuo Toa interrupt your rest.",oPC);
    }

   ApplyRestPenalty(oPC);
  }

 if (GetStringLeft(sArea,9)=="ar_udarkb" && GetStringRight(sArea,3) != "001")
  {
   switch (d4())
    {
     case 1:

     for (nSpawn=1; nSpawn <= nRndC; nSpawn++)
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

     case 3:

      for (nSpawn=1; nSpawn <=nRndD; nSpawn++)
       {
        CreateObject(OBJECT_TYPE_CREATURE,"gelcube002",lPC);
       }

     FloatingTextStringOnCreature("You awake just in time to avoid being engulfed by an approaching Gelatinous Cube.",oPC);
     break;

     case 4:

     CreateObject(OBJECT_TYPE_CREATURE,"elemair002",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"elemair002",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"elemearth002",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"elemearth002",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"elemfire002",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"elemfire002",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"elemwater002",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"elemwater002",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"elemair003",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"elemearth003",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"elemfire003",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"elemwater003",lPC);

     switch (d4())
      {
       case 1:
       CreateObject(OBJECT_TYPE_CREATURE,"elemair004",lPC);
       break;

       case 2:
       CreateObject(OBJECT_TYPE_CREATURE,"elemearth004",lPC);
       break;

       case 3:
       CreateObject(OBJECT_TYPE_CREATURE,"elemfire004",lPC);
       break;

       case 4:
       CreateObject(OBJECT_TYPE_CREATURE,"elemwater004",lPC);
       break;
      }

     if (nLevel > 27)
      {
       switch (d4())
        {
         case 1:
         CreateObject(OBJECT_TYPE_CREATURE,"elemair005",lPC);
         break;

         case 2:
         CreateObject(OBJECT_TYPE_CREATURE,"elemearth005",lPC);
         break;

         case 3:
         CreateObject(OBJECT_TYPE_CREATURE,"elemfire005",lPC);
         break;

         case 4:
         CreateObject(OBJECT_TYPE_CREATURE,"elemwater005",lPC);
         break;
        }
      }

     FloatingTextStringOnCreature("You awaken to find a mass of Elementals advancing on you.",oPC);
     break;
    }
  }

 if (GetStringLeft(sArea,8)=="ar_uxerx" || sArea=="ar_udarkb001")
  {
   if (sArea=="ar_uxerx007")
    {
     for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"golemdf001",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndD; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"wraith002",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"wraith002",lPC);
      }
    }

   else
    {
     for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"mohrg002",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndC+1; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"hookhorror004",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndA+1; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"umberhulk004",lPC);
      }

     if (nLevel > 27)
      CreateObject(OBJECT_TYPE_CREATURE,"mohrg001",lPC);
    }

   FloatingTextStringOnCreature("You awake just in time to meet an attack by undead horrors.",oPC);
   ApplyRestPenalty(oPC);
  }

 if (GetStringLeft(sArea,9)=="ar_udarkc")
  {
   if (nRndE > 16)
    {
     for (nSpawn=1; nSpawn <=nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"kuotoa001",lPC);
      }

     for (nSpawn=1; nSpawn <=nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"kuotoa002",lPC);
      }

     for (nSpawn=1; nSpawn <=nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"kuotoa003",lPC);
      }


     CreateObject(OBJECT_TYPE_CREATURE,"kuotoa004",lPC);

     if (nLevel > 27)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"kuotoa005",lPC);

       if (d2()==2)
        CreateObject(OBJECT_TYPE_CREATURE,"kuotoa007",lPC);
      }

     FloatingTextStringOnCreature("Patrolling Kuo Toa interrupt your rest.",oPC);
    }

   else if (nRndE > 10)
    {
     for (nSpawn=1; nSpawn <= nRndD; nSpawn++)
        {
         CreateObject(OBJECT_TYPE_CREATURE,"displacer001",lPC);
        }

       FloatingTextStringOnCreature("A pack of displacer beasts has crept up on you as you rested.",oPC);
     }

   else
      {
       for (nSpawn=1; nSpawn <= nRndD; nSpawn++)
        {
         CreateObject(OBJECT_TYPE_CREATURE,"troll002",lPC);
        }

       for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
        {
         CreateObject(OBJECT_TYPE_CREATURE,"troll003",lPC);
        }

       FloatingTextStringOnCreature("You wake suddenly, to see a voracious troll charging at you.",oPC);
      }

   ApplyRestPenalty(oPC);
  }

 if (GetStringLeft(sArea,10)=="ar_rndcave")
  {
   if (nRndE==20)
    {
     for (nSpawn=1; nSpawn <= nRndC; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"rustmonster001",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"rustmonster002",lPC);
      }

     FloatingTextStringOnCreature("You awake to find Rust Monsters swarming around you.",oPC);
    }

   else if (nRndE==19)
    {
     for (nSpawn=1; nSpawn <=nRndC; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"basilisk001",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"basilisk002",lPC);
      }

     FloatingTextStringOnCreature("As you start awake, you see the deadly glowing eyes of a basilisk before you.",oPC);
    }

   else if (nRndE > 9)
    {
      for (nSpawn=1; nSpawn <= nRndB+1; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"umberhulk001",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"umberhulk002",lPC);
      }

     if (nLevel > 27)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"umberhulk003",lPC);
      }

     FloatingTextStringOnCreature("You awaken to find an Umber Hulk towering over you, ready to start clawing you apart.",oPC);
    }

   else
    {
     for (nSpawn=1; nSpawn <=nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"drider001",lPC);
      }

     for (nSpawn=1; nSpawn <=nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"drider002",lPC);
      }


     CreateObject(OBJECT_TYPE_CREATURE,"drider003",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"drider004",lPC);

     if (nLevel > 27)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"drider005",lPC);
       CreateObject(OBJECT_TYPE_CREATURE,"drider006",lPC);
      }

     FloatingTextStringOnCreature("You are awakened by driders shrieking with hatred and hunger for your blood.",oPC);
    }

   ApplyRestPenalty(oPC);
  }

 if (GetStringLeft(sArea,10)=="ar_mflayer")
  {
   for (nSpawn=1; nSpawn <=nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"goblinmf001",lPC);
      }

   for (nSpawn=1; nSpawn <=nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"goblinmf002",lPC);
      }

   for (nSpawn=1; nSpawn <=nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"koboldmf001",lPC);
      }

   for (nSpawn=1; nSpawn <=nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"orcmf001",lPC);
      }

   for (nSpawn=1; nSpawn <=nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"orcmf002",lPC);
      }

   for (nSpawn=1; nSpawn <=nRndB+1; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"illithid002",lPC);
      }

   CreateObject(OBJECT_TYPE_CREATURE,"illithid003",lPC);
   CreateObject(OBJECT_TYPE_CREATURE,"illithid004",lPC);
   CreateObject(OBJECT_TYPE_CREATURE,"ogremf001",lPC);
   CreateObject(OBJECT_TYPE_CREATURE,"illithid005",lPC);

   FloatingTextStringOnCreature("You awake to find a Mind Flayer's tentacles reaching for your head, interrupting a nightmare that was actually less horrifying.",oPC);
   ApplyRestPenalty(oPC);
  }

 if (GetStringLeft(sArea,11)=="ar_beholder")
  {
   for (nSpawn=1; nSpawn <=nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"beholder002",lPC);
      }

   for (nSpawn=1; nSpawn <=nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"beholder005",lPC);
      }

   CreateObject(OBJECT_TYPE_CREATURE,"beholder006",lPC);

   if (nLevel > 27 || d10() > 6)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"beholder003",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"beholder004",lPC);
    }

   FloatingTextStringOnCreature("You awake to find yourself eye to eye with a Beholder.",oPC);
   ApplyRestPenalty(oPC);
  }

 if (GetStringLeft(sArea,7)=="ar_drow")
  {
   for (nSpawn=1; nSpawn <=nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"drow001",lPC);
      }

   for (nSpawn=1; nSpawn <=nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"drow002",lPC);
      }

   for (nSpawn=1; nSpawn <=nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"drow003",lPC);
      }

    if (d8() < 7)
     CreateObject(OBJECT_TYPE_CREATURE,"drow005",lPC);

    if (d10() < 5)
      CreateObject(OBJECT_TYPE_CREATURE,"drow008",lPC);

   CreateObject(OBJECT_TYPE_CREATURE,"drow007",lPC);

   if  (nLevel > 29)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"drow004",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"drow006",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"drow009",lPC);
    }

   else if  (nLevel > 26)
    {
     switch (d6())
      {
       case 1:
       CreateObject(OBJECT_TYPE_CREATURE,"drow004",lPC);
       break;

       case 2:
       CreateObject(OBJECT_TYPE_CREATURE,"drow006",lPC);
       break;

       case 3:
       CreateObject(OBJECT_TYPE_CREATURE,"drow009",lPC);
       break;

       case 4:
       CreateObject(OBJECT_TYPE_CREATURE,"drow004",lPC);
       CreateObject(OBJECT_TYPE_CREATURE,"drow006",lPC);
       break;

       case 5:
       CreateObject(OBJECT_TYPE_CREATURE,"drow004",lPC);
       CreateObject(OBJECT_TYPE_CREATURE,"drow009",lPC);
       break;

       case 6:
       CreateObject(OBJECT_TYPE_CREATURE,"drow006",lPC);
       CreateObject(OBJECT_TYPE_CREATURE,"drow009",lPC);
       break;
      }
    }

   FloatingTextStringOnCreature("A drow patrol returning to base interrupts your rest.",oPC);
   ApplyRestPenalty(oPC);
  }

 if (sArea=="ar_duergar002")
  {
   for (nSpawn=1; nSpawn <=nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"duergar001",lPC);
      }

   for (nSpawn=1; nSpawn <=nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"duergar002",lPC);
      }

   for (nSpawn=1; nSpawn <=nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"duergar003",lPC);
      }

   CreateObject(OBJECT_TYPE_CREATURE,"duergar004",lPC);
   CreateObject(OBJECT_TYPE_CREATURE,"duergar005",lPC);

   if (nLevel > 28)
    {
     for (nSpawn=1; nSpawn <=nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"duergar006",lPC);
      }
     }

   else
    CreateObject(OBJECT_TYPE_CREATURE,"duergar006",lPC);

   FloatingTextStringOnCreature("A duergar patrol returning to base interrupts your rest.",oPC);
   ApplyRestPenalty(oPC);
  }

 if (sArea=="ar_duergar001")
  {
   for (nSpawn=1; nSpawn <=nRndC; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"quasit001",lPC);
      }

   for (nSpawn=1; nSpawn <=nRndC; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"vrock001",lPC);
      }

   for (nSpawn=1; nSpawn <=nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"hezrou001",lPC);
      }

   for (nSpawn=1; nSpawn <=nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"nabassu001",lPC);
      }

   for (nSpawn=1; nSpawn <=nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"glabrezu001",lPC);
      }

   if (nLevel > 28)
    {
     for (nSpawn=1; nSpawn <=nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"glabrezu002",lPC);
      }

     CreateObject(OBJECT_TYPE_CREATURE,"marilith001",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"nalfeshnee001",lPC);
    }

   else
    {
     CreateObject(OBJECT_TYPE_CREATURE,"glabrezu002",lPC);

     if (d6() > 5)
      CreateObject(OBJECT_TYPE_CREATURE,"marilith001",lPC);

     if (d6() < 2)
      CreateObject(OBJECT_TYPE_CREATURE,"nalfeshnee001",lPC);
    }

   if (GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_portalc") < 5)
    FloatingTextStringOnCreature("It appears that more Tanar'ri came out of the portal while you were resting.",oPC);

   else
    FloatingTextStringOnCreature("Unfortunately for your plans to rest, it appears there were some Tanar'ri remaining on this side of the portal, hidden somewhere until now.",oPC);

   ApplyRestPenalty(oPC);
  }

 if (GetStringLeft(sArea,10)=="ar_aboleth")
  {
   for (nSpawn=1; nSpawn <=nRndB; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"kuotoa001",lPC);
    }

   for (nSpawn=1; nSpawn <=nRndB; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"kuotoa002",lPC);
    }

   for (nSpawn=1; nSpawn <=nRndA; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"kuotoa003",lPC);
    }

   for (nSpawn=1; nSpawn <=nRndA; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"helmhorror003",lPC);
    }

   CreateObject(OBJECT_TYPE_CREATURE,"kuotoa004",lPC);

   if (nLevel > 27)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"kuotoa005",lPC);

     if (d2()==2)
      CreateObject(OBJECT_TYPE_CREATURE,"kuotoa007",lPC);
    }

   FloatingTextStringOnCreature("Patrolling Kuo Toa interrupt your rest.",oPC);

   ApplyRestPenalty(oPC);
  }

 if (sArea=="ar_explforest001")
  {
   for (nSpawn=1; nSpawn <=nRndD; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"krenshar002",lPC);
    }

   for (nSpawn=1; nSpawn <=nRndB; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"krenshar003",lPC);
    }

   FloatingTextStringOnCreature("You start awake to find yourself staring into the bizarre visage of a Krenshar.",oPC);

   ApplyRestPenalty(oPC);
  }

 if (GetStringLeft(sArea,9)=="ar_udarkd")
  {
   for (nSpawn=1; nSpawn <=nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"drider001",lPC);
      }

   for (nSpawn=1; nSpawn <=nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"drider002",lPC);
      }

   for (nSpawn=1; nSpawn <=nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"drider003",lPC);
      }

   for (nSpawn=1; nSpawn <=nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"drider004",lPC);
      }

   for (nSpawn=1; nSpawn <=nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"drider005",lPC);
      }

   for (nSpawn=1; nSpawn <=nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"drider006",lPC);
      }

   FloatingTextStringOnCreature("You are awakened by driders shrieking with hatred and hunger for your blood.",oPC);
   ApplyRestPenalty(oPC);
  }

 if (GetStringLeft(sArea,9)=="ar_udarke")
  {
   for (nSpawn=1; nSpawn <=nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"shadow001",lPC);
      }

  for (nSpawn=1; nSpawn <=nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"shadow002",lPC);
      }

   for (nSpawn=1; nSpawn <=nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"shadow003",lPC);
      }

   for (nSpawn=1; nSpawn <=nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"shadow004",lPC);
      }

   for (nSpawn=1; nSpawn <=nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"shadow005",lPC);
      }

   CreateObject(OBJECT_TYPE_CREATURE,"shadow006",lPC);

   FloatingTextStringOnCreature("You wake suddenly, feeling unsettled for no clear reason. Then you notice that the shadows around you are moving.",oPC);
   ApplyRestPenalty(oPC);
  }

 /*for (nSpawn=1; nSpawn <= nRndD; nSpawn++)
        {
         CreateObject(OBJECT_TYPE_CREATURE,"hookhorror001",lPC);
        }

       for (nSpawn=1; nSpawn <= nRndC; nSpawn++)
        {
         CreateObject(OBJECT_TYPE_CREATURE,"hookhorror002",lPC);
        }

       if (nLevel > 25)
        CreateObject(OBJECT_TYPE_CREATURE,"hookhorror003",lPC);

       if (nLevel > 27)
        CreateObject(OBJECT_TYPE_CREATURE,"hookhorror003",lPC);

       FloatingTextStringOnCreature("You awake just in time to roll out of the way of a Hook Horror's claw.",oPC);*/
}
