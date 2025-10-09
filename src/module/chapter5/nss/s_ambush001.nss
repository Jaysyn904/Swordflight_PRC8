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
 int nRndF=Random(5)+1;

 if (GetStringLeft(sArea,11)=="ar_kozquest")
  {
   if (GetLocalInt(GetModule(),"KOZEVIL")==TRUE)
    {
     for (nSpawn=1; nSpawn <= nRndD; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"archon003",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndC+1; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"archon002",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndB+1; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"archon004",lPC);
      }

     FloatingTextStringOnCreature("A cry of 'Justice will be served!' awakens you.",oPC);
    }

   else
    {
     for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"cultist001",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"cultist002",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"cultist005",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"cultist006",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"cultist007",lPC);
      }

     CreateObject(OBJECT_TYPE_CREATURE,"cultist003",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"cultist004",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"cultist008",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"cultist009",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"cultist010",lPC);

     FloatingTextStringOnCreature("A roving band of Talosians interrupts your rest.",oPC);
    }

   ApplyRestPenalty(oPC);
  }

 if (GetStringLeft(sArea,8)=="ar_abyss")
  {
   if (GetStringLeft(sArea,12)=="ar_abyssyngo")
    {
     for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"barlgura001",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"barlgura002",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"hezrou001",lPC);
      }

     CreateObject(OBJECT_TYPE_CREATURE,"hezrou002",lPC);

     if (((40-nLevel)+nRndE) < 20)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"nalfeshnee001",lPC);

       for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
        {
         CreateObject(OBJECT_TYPE_CREATURE,"quasit001",lPC);
        }
      }
    }

   else
    {
     for (nSpawn=1; nSpawn <= nRndD; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"quasit001",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"vrock001",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"hezrou001",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"nabassu001",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"succubus001",lPC);
      }

     if (((40-nLevel)+nRndE) < 20)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"hezrou002",lPC);
       CreateObject(OBJECT_TYPE_CREATURE,"nabassu002",lPC);
       CreateObject(OBJECT_TYPE_CREATURE,"succubus002",lPC);
       CreateObject(OBJECT_TYPE_CREATURE,"nalfeshnee001",lPC);
      }

     else
      {
       switch (Random(4)+1)
        {
         case 1:
         CreateObject(OBJECT_TYPE_CREATURE,"hezrou002",lPC);
         break;

         case 2:
         CreateObject(OBJECT_TYPE_CREATURE,"nabassu002",lPC);
         break;

         case 3:
         CreateObject(OBJECT_TYPE_CREATURE,"succubus002",lPC);
         break;

         case 4:
         CreateObject(OBJECT_TYPE_CREATURE,"nalfeshnee001",lPC);
         break;
        }
      }
    }

   FloatingTextStringOnCreature("Your rest is interrupted by attacking Tanar'ri. Hardly a surprising event in the Abyss.",oPC);
   ApplyRestPenalty(oPC);
  }

 if (GetStringLeft(sArea,11)=="ar_warquest")
  {
   for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"golemam001",lPC);
    }

   for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"golemam002",lPC);
    }

   for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"orc001",lPC);
    }

   for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"orc002",lPC);
    }

   for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"orc005",lPC);
    }

   for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"orc006",lPC);
    }

   if (nRndA==1)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"orc003",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"orc004",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"orc009",lPC);
    }

   else
    {
     CreateObject(OBJECT_TYPE_CREATURE,"orc007",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"orc008",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"orc010",lPC);
    }

   FloatingTextStringOnCreature("The clanking of golems and war cries of orcs awaken you.",oPC);
   ApplyRestPenalty(oPC);
  }

 if (GetStringLeft(sArea,11)=="ar_mnkquest")
  {
   for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"golclay002",lPC);
      }

  for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"golstone002",lPC);
      }

  for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"hharcher001",lPC);
      }

  CreateObject(OBJECT_TYPE_CREATURE,"golflesh002",lPC);

  FloatingTextStringOnCreature("You are attacked by golems while attempting to rest.",oPC);
  ApplyRestPenalty(oPC);
 }

 if (GetStringLeft(sArea,11)=="ar_rogquest")
  {
   for (nSpawn=1; nSpawn <= nRndC; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"thiefshadow003",lPC);
    }

   FloatingTextStringOnCreature("Shadow Thief Assassins attack you while you attempt to rest.",oPC);
   ApplyRestPenalty(oPC);
  }

 if (GetStringLeft(sArea,11)=="ar_clrquest")
  {
   for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"ghoul002",lPC);
    }

   for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"wight002",lPC);
    }

   for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"skeleton001",lPC);
    }

   for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"skeleton002",lPC);
    }

   for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"wraith002",lPC);
    }

   if (nRndC < 3)
    CreateObject(OBJECT_TYPE_CREATURE,"skeleton003",lPC);

   else
    CreateObject(OBJECT_TYPE_CREATURE,"wraith003",lPC);

   FloatingTextStringOnCreature("You wake suddenly to find that you have been surrounded by Undead horrors while you slept.",oPC);
   ApplyRestPenalty(oPC);
  }

 if (GetStringLeft(sArea,11)=="ar_drdquest")
  {
   for (nSpawn=1; nSpawn <= nRndC; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"werewolf001",lPC);
    }

   for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"werewolf002",lPC);
    }

   for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"werewolf003",lPC);
    }

   CreateObject(OBJECT_TYPE_CREATURE,"werewolf004",lPC);

   for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"wolf001",lPC);
    }

   for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"wolf002",lPC);
    }

   FloatingTextStringOnCreature("Wolf howls startle you out of sleep.",oPC);
   ApplyRestPenalty(oPC);
  }

 if (GetStringLeft(sArea,11)=="ar_arcquest")
  {
   for (nSpawn=1; nSpawn <= nRndA+1; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"phoenix001",lPC);
    }

   for (nSpawn=1; nSpawn <= nRndA+1; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"phoenix002",lPC);
    }

   for (nSpawn=1; nSpawn <= nRndC; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"elemfire002",lPC);
    }

   for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"elemfire003",lPC);
    }

   for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"elemfire004",lPC);
    }

   CreateObject(OBJECT_TYPE_CREATURE,"elemfire005",lPC);

   if (nRndE > 15)
   CreateObject(OBJECT_TYPE_CREATURE,"elemfire006",lPC);

   FloatingTextStringOnCreature("You wake to find that Phoenix Guards and elementals have converged on you while you rested.",oPC);
   ApplyRestPenalty(oPC);
  }

 if (GetStringLeft(sArea,10)=="ar_dragong")
  {
   for (nSpawn=1; nSpawn <= nRndC; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"kobold001",lPC);
    }

   for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"kobold002",lPC);
    }

   for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"kobold005",lPC);
    }

   for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"kobold006",lPC);
    }

   CreateObject(OBJECT_TYPE_CREATURE,"kobold003",lPC);
   CreateObject(OBJECT_TYPE_CREATURE,"kobold004",lPC);
   FloatingTextStringOnCreature("A kobold patrol finds you while you are attempting to rest.",oPC);
   ApplyRestPenalty(oPC);
  }

 if (GetStringLeft(sArea,10)=="ar_dragons")
  {
   for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"arcticdwarf001",lPC);
    }

   for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"arcticdwarf002",lPC);
    }

   for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"snowelf001",lPC);
    }

   for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"snowelf003",lPC);
    }

   for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"snowelf004",lPC);
    }

   CreateObject(OBJECT_TYPE_CREATURE,"arcticdwarf003",lPC);
   CreateObject(OBJECT_TYPE_CREATURE,"snowelf002",lPC);
   CreateObject(OBJECT_TYPE_CREATURE,"snowelf005",lPC);
   FloatingTextStringOnCreature("Patrolling elves and dwarves find you while you are attempting to rest.",oPC);
   ApplyRestPenalty(oPC);
  }

 if (GetStringLeft(sArea,8)=="ar_sharp")
  {
   if (nRndE > 18)
    {
     for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"kobold001",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"kobold002",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"kobold005",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"kobold006",lPC);
      }

     CreateObject(OBJECT_TYPE_CREATURE,"kobold003",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"kobold004",lPC);

     FloatingTextStringOnCreature("A group of kobolds wandering the forest comes upon you while you are attempting to rest.",oPC);
    }

   else if (nRndE > 15)
    {
     for (nSpawn=1; nSpawn <= nRndC+1; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"ettercap001",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndC+1; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"spiderphase001",lPC);
      }

      CreateObject(OBJECT_TYPE_CREATURE,"ettercap002",lPC);

     FloatingTextStringOnCreature("You awake to find the hideous visages of giant spiders and Ettercaps before you. The nightmares you were awoken from were less horrifying.",oPC);
    }

   else if (nRndE > 12)
    {
     for (nSpawn=1; nSpawn <= nRndC; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"gnoll001",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"gnoll002",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"gnoll003",lPC);
      }

     CreateObject(OBJECT_TYPE_CREATURE,"gnoll004",lPC);

     FloatingTextStringOnCreature("Howling Gnolls startle you out of your sleep.",oPC);
    }

   else if (nRndE > 7)
    {
     for (nSpawn=1; nSpawn <= nRndD; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"goblin015",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"goblin020",lPC);
      }

     FloatingTextStringOnCreature("Patrolling Goblin Worg Riders come across you while you are attempting to rest.",oPC);
    }

   else
    {
     for (nSpawn=1; nSpawn <= nRndC; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"werewolf001",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"werewolf002",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"werewolf003",lPC);
      }

     CreateObject(OBJECT_TYPE_CREATURE,"werewolf004",lPC);

     FloatingTextStringOnCreature("Wolf howls startle you out of sleep.",oPC);
   }

   ApplyRestPenalty(oPC);
  }

 if (GetStringLeft(sArea,9)=="ar_ambush" || GetStringLeft(sArea,11)=="ar_merccamp" || GetStringLeft(sArea,11)=="ar_sunkhome"
     || GetStringLeft(sArea,7)=="ar_wild")
  {
   CreateObject(OBJECT_TYPE_CREATURE,"ahunter001",lPC);
   CreateObject(OBJECT_TYPE_CREATURE,"ahunter002",lPC);
   CreateObject(OBJECT_TYPE_CREATURE,"ahunter003",lPC);
   CreateObject(OBJECT_TYPE_CREATURE,"ahunter004",lPC);
   CreateObject(OBJECT_TYPE_CREATURE,"ahunter005",lPC);
   CreateObject(OBJECT_TYPE_CREATURE,"ahunter006",lPC);

   if (nRndA==2)
    CreateObject(OBJECT_TYPE_CREATURE,"ahunter007",lPC);

   if (nRndB==3)
    CreateObject(OBJECT_TYPE_CREATURE,"ahunter008",lPC);

   FloatingTextStringOnCreature("Some bounty-hunting adventurers manage to track you down while you sleep.",oPC);
   ApplyRestPenalty(oPC);
  }

 if (GetStringLeft(sArea,11)=="ar_slimelab")
  {
   for (nSpawn=1; nSpawn <=nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"slimegreen001",lPC);
      }

   for (nSpawn=1; nSpawn <=nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"mustardjelly001",lPC);
      }

   for (nSpawn=1; nSpawn <=nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"regenooze001",lPC);
      }

   FloatingTextStringOnCreature("You wake to find that various slimes were just about to ooze over you.",oPC);
   ApplyRestPenalty(oPC);
  }

 if (sArea=="ar_darkcavern002")
  {
   for (nSpawn=1; nSpawn <=nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"drow001",lPC);
      }

   for (nSpawn=1; nSpawn <=nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"drow002",lPC);
      }

   for (nSpawn=1; nSpawn <=nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"drow003",lPC);
      }

   for (nSpawn=1; nSpawn <=nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"drow004",lPC);
      }

   for (nSpawn=1; nSpawn <=nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"drow006",lPC);
      }

   for (nSpawn=1; nSpawn <=nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"drow009",lPC);
      }

   CreateObject(OBJECT_TYPE_CREATURE,"drow005",lPC);
   CreateObject(OBJECT_TYPE_CREATURE,"drow008",lPC);
   CreateObject(OBJECT_TYPE_CREATURE,"drow007",lPC);

   FloatingTextStringOnCreature("A drow patrol returning to base interrupts your rest.",oPC);
   ApplyRestPenalty(oPC);
  }

 if (sArea != "ar_darkcavern002" && GetStringLeft(sArea,13)=="ar_darkcavern")
  {
   switch (nRndF)
    {
     case 1:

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
     break;

     case 2:

     for (nSpawn=1; nSpawn <=nRndB+1; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"slimegreen001",lPC);
      }

     for (nSpawn=1; nSpawn <=nRndB+1; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"mustardjelly001",lPC);
      }

     /*for (nSpawn=1; nSpawn <=nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"regenooze001",lPC);
      }*/

     FloatingTextStringOnCreature("You wake to find that various slimes were just about to ooze over you.",oPC);
     break;

     case 3:

     for (nSpawn=1; nSpawn <=nRndC; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"basilisk001",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"basilisk002",lPC);
      }

     FloatingTextStringOnCreature("As you start awake, you see the deadly glowing eyes of a basilisk before you.",oPC);
     break;

     case 4:

     for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"umberhulk001",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"umberhulk002",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"umberhulk003",lPC);
      }

     FloatingTextStringOnCreature("You awaken to find an Umber Hulk towering over you, ready to start clawing you apart.",oPC);
     break;

     case 5:

     for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"devourer003",lPC);
      }

    for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"minotaurmf001",lPC);
      }

    for (nSpawn=1; nSpawn <= nRndA+1; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"illithid002",lPC);
      }

     for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
      {
       CreateObject(OBJECT_TYPE_CREATURE,"illithid005",lPC);
      }

     CreateObject(OBJECT_TYPE_CREATURE,"koboldmf001",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"koboldmf002",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"orcmf001",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"orcmf002",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"ogremf001",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"illithid003",lPC);
     CreateObject(OBJECT_TYPE_CREATURE,"illithid004",lPC);

     FloatingTextStringOnCreature("You awake to find a Mind Flayer's tentacles reaching for your head, interrupting a nightmare that was actually less horrifying.",oPC);
     break;
    }

   ApplyRestPenalty(oPC);
  }

 if (GetStringLeft(sArea,9)=="ar_behold")
  {
   for (nSpawn=1; nSpawn <= nRndB; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"beholder002",lPC);
    }

   for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"behholder005",lPC);
    }

   for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"beholder003",lPC);
    }

   for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"beholder006",lPC);
    }

   for (nSpawn=1; nSpawn <= nRndC+1; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"deadbird001",lPC);
    }

   FloatingTextStringOnCreature("You awake to find yourself eye to eye with a Beholder.",oPC);
   ApplyRestPenalty(oPC);
  }

 if (GetStringLeft(sArea,10)=="ar_vehlarr")
  {
   for (nSpawn=1; nSpawn <= nRndC+1; nSpawn++)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"werewolf009",lPC);
    }

   CreateObject(OBJECT_TYPE_CREATURE,"werewolf010",lPC);

   FloatingTextStringOnCreature("Unable to rest themselves, these ghosts think you should not be permitted to do so either.",oPC);
   ApplyRestPenalty(oPC);
  }
}
