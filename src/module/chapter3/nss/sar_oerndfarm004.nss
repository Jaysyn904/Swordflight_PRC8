#include "x0_i0_secret"

void main()
{
 object oPC=GetEnteringObject();
 object oArea=OBJECT_SELF;
 object oDoorA=GetObjectByTag("dr_rndtrap101");
 object oDoorB=GetObjectByTag("dr_rndtrap102");
 object oDoorC=GetObjectByTag("dr_rndtrap105");
 int nRndA=Random(5)+1;
 int nRndB=d4()+1;
 int nRndC=d4()+1;
 object oTrsA=GetObjectByTag("pl_rndloot102");
 object oTrsB=GetObjectByTag("pl_rndloot103");
 object oTrsC=GetObjectByTag("pl_rndloot104");
 object oTrsD=GetObjectByTag("pl_rndloot105");
 object oTrsE=GetObjectByTag("pl_rndloot106");
 object oTrsF=GetObjectByTag("pl_rndloot107");
 object oTrsG=GetObjectByTag("pl_rndloot108");
 object oTrsH=GetObjectByTag("pl_rndloot109");
 object oTrsI=GetObjectByTag("pl_rndloot110");
 object oTrsJ=GetObjectByTag("pl_rndloot111");
 object oTrsK=GetObjectByTag("pl_rndloot112");
 object oTrsL=GetObjectByTag("pl_rndloot113");
 object oTrsM=GetObjectByTag("pl_rndloot114");
 object oTrsN=GetObjectByTag("pl_rndloot115");
 object oTrsO=GetObjectByTag("pl_rndloot116");
 object oTrsP=GetObjectByTag("pl_rndloot117");
 object oTrsQ=GetObjectByTag("pl_rndloot118");
 object oTrsR=GetObjectByTag("pl_rndloot119");
 object oGolem=GetObjectByTag("gobgolem001");
 location lGolA=GetLocation(GetObjectByTag("wp_rndgolem001"));
 location lGolB=GetLocation(GetObjectByTag("wp_rndgolem002"));
 location lGolC=GetLocation(GetObjectByTag("wp_rndgolem003"));
 int nRndD=Random(4)+1;
 object oBush=GetObjectByTag("pl_fenbush101");
 object oRockA=GetObjectByTag("pl_rndrock101");
 object oRockB=GetObjectByTag("pl_rndrock102");
 int nRndE=d2();
 location lChest=GetLocation(GetObjectByTag("wp_rndcave005"));
 object oChestA=GetObjectByTag("pl_rndloot101");
 object oChestB=GetObjectByTag("pl_rndmimic101");

 if (!GetIsPC(oPC))
  return;

 if (GetWeather(oArea)==WEATHER_RAIN && GetSkyBox(oArea)==SKYBOX_GRASS_CLEAR)
  {
   SetSkyBox(SKYBOX_GRASS_STORM,oArea);
  }

 else if (GetSkyBox(oArea) != SKYBOX_GRASS_CLEAR)
  {
   SetSkyBox(SKYBOX_GRASS_CLEAR,oArea);
  }

 SetLocalInt(oBush,"PCTALK",0);

 SetLocalInt(oDoorA,"PCTALK",nRndA);
 SetLocalInt(oDoorB,"PCTALK",nRndB);
 SetLocalInt(oDoorC,"PCTALK",nRndC);

 if (GetIsSecretItemOpen(oDoorA))
  AssignCommand(oDoorA,ActionPlayAnimation(ANIMATION_PLACEABLE_CLOSE));

 if (GetIsSecretItemOpen(oDoorB))
  AssignCommand(oDoorB,ActionPlayAnimation(ANIMATION_PLACEABLE_CLOSE));

 if (GetIsSecretItemOpen(oDoorC))
  AssignCommand(oDoorC,ActionPlayAnimation(ANIMATION_PLACEABLE_CLOSE));

 SetLocked(oDoorA,TRUE);
 SetLocked(oDoorB,TRUE);
 SetLocked(oDoorC,TRUE);
 SetLocalInt(oDoorA,"ATTEMPTS",0);
 SetLocalInt(oDoorB,"ATTEMPTS",0);
 SetLocalInt(oDoorC,"ATTEMPTS",0);
 SetLocalInt(oDoorA,"ONCEDONE",FALSE);
 SetLocalInt(oDoorA,"ONCEDONE2",FALSE);
 SetLocalInt(oDoorA,"ONCEDONE3",FALSE);
 SetLocalInt(oDoorB,"ONCEDONE",FALSE);
 SetLocalInt(oDoorB,"ONCEDONE2",FALSE);
 SetLocalInt(oDoorB,"ONCEDONE3",FALSE);
 SetLocalInt(oDoorC,"ONCEDONE",FALSE);
 SetLocalInt(oDoorC,"ONCEDONE2",FALSE);
 SetLocalInt(oDoorC,"ONCEDONE3",FALSE);

 if (nRndA==5)
  SetLockKeyRequired(oDoorA,FALSE);

 else
  SetLockKeyRequired(oDoorA,TRUE);

 if (nRndB==5)
  SetLockKeyRequired(oDoorB,FALSE);

 else
  SetLockKeyRequired(oDoorB,TRUE);

 if (nRndC==5)
  SetLockKeyRequired(oDoorC,FALSE);

 else
  SetLockKeyRequired(oDoorC,TRUE);

 SetLocalInt(oTrsA,"READY",TRUE);
 SetLocalInt(oTrsB,"X0_TREASURE_HAS_BEEN_GENERATED",FALSE);
 SetLocalInt(oTrsC,"ONCEDONE",FALSE);
 SetLocalInt(oTrsD,"X0_TREASURE_HAS_BEEN_GENERATED",FALSE);
 SetLocalInt(oTrsE,"READY",TRUE);
 SetLocalInt(oTrsF,"X0_TREASURE_HAS_BEEN_GENERATED",FALSE);
 SetLocalInt(oTrsG,"ONCEDONE",FALSE);
 SetLocalInt(oTrsH,"X0_TREASURE_HAS_BEEN_GENERATED",FALSE);
 SetLocalInt(oTrsI,"READY",TRUE);
 SetLocalInt(oTrsJ,"READY",TRUE);
 SetLocalInt(oTrsK,"READY",TRUE);
 SetLocalInt(oTrsL,"READY",TRUE);
 SetLocalInt(oTrsM,"X0_TREASURE_HAS_BEEN_GENERATED",FALSE);
 SetLocalInt(oTrsN,"X0_TREASURE_HAS_BEEN_GENERATED",FALSE);
 SetLocalInt(oTrsO,"ONCEDONE",FALSE); //X0_TREASURE, etc.
 SetLocalInt(oTrsP,"X0_TREASURE_HAS_BEEN_GENERATED",FALSE);
 SetLocalInt(oTrsQ,"ONCEDONE",FALSE);
 SetLocalInt(oTrsR,"ONCEDONE",FALSE);

 if (!GetIsTrapped(oTrsQ))
  {
   CreateTrapOnObject(TRAP_BASE_TYPE_DEADLY_SONIC,oTrsQ,STANDARD_FACTION_HOSTILE,"sob_disarm001");
   SetTrapDetectDC(oTrsQ,11);
   SetTrapDisarmDC(oTrsQ,33);
  }

 if (!GetIsTrapped(oTrsR))
  {
   CreateTrapOnObject(TRAP_BASE_TYPE_DEADLY_FROST,oTrsR,STANDARD_FACTION_HOSTILE,"sob_disarm001");
   SetTrapDetectDC(oTrsR,11);
   SetTrapDisarmDC(oTrsR,33);
  }

 if (GetIsObjectValid(oGolem))
  DestroyObject(oGolem);

 if (nRndD==1)
  CreateObject(OBJECT_TYPE_CREATURE,"gobgolem001",lGolA);

 else if (nRndD==2)
  CreateObject(OBJECT_TYPE_CREATURE,"gobgolem001",lGolB);

 else if (nRndD==3)
  CreateObject(OBJECT_TYPE_CREATURE,"gobgolem001",lGolC);

 //Special Treasure Settings - previously handled in sar_oerndfarm001

 SetLocalInt(oBush,"PCTALK",0);
 SetLocalInt(oRockA,"X0_TREASURE_HAS_BEEN_GENERATED",FALSE);
 SetLocalInt(oRockB,"X0_TREASURE_HAS_BEEN_GENERATED",FALSE);

 if (nRndE==1)
  {
   if (GetIsObjectValid(oChestB))
    DestroyObject(oChestB);

   if (GetIsObjectValid(oChestA))
    DestroyObject(oChestA);

   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_lootchest001",lChest,FALSE,"pl_rndloot101");
  }

 else
  {
   if (GetIsObjectValid(oChestA))
    DestroyObject(oChestA);

   if (GetIsObjectValid(oChestB))
    DestroyObject(oChestB);

   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_mimic001",lChest,FALSE,"pl_rndmimic101");
  }
}
