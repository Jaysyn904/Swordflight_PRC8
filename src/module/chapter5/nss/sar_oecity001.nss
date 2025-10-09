//Set Weather & arrange to have some commoners milling about during the day, but not at night. Start initial convo.

#include "x0_inc_henai"

void main()
{
 object oPC=GetEnteringObject();
 object oArea=OBJECT_SELF;
 int nWeather=GetWeather(oArea);
 int nSkybox=GetSkyBox(oArea);
 int nDoneA=GetLocalInt(OBJECT_SELF,"SPAWNDONE");
 object oReference=GetObjectByTag("wp_cmnrspwn101");
 location lSpawnA=GetLocation(GetObjectByTag("wp_cmnrspwn101"));
 location lSpawnB=GetLocation(GetObjectByTag("wp_cmnrspwn102"));
 location lSpawnC=GetLocation(GetObjectByTag("wp_cmnrspwn103"));
 location lSpawnD=GetLocation(GetObjectByTag("wp_cmnrspwn104"));
 location lSpawnE=GetLocation(GetObjectByTag("wp_cmnrspwn105"));
 location lSpawnF=GetLocation(GetObjectByTag("wp_cmnrspwn106"));
 location lSpawnG=GetLocation(GetObjectByTag("wp_cmnrspwn107"));
 location lSpawnH=GetLocation(GetObjectByTag("wp_cmnrspwn108"));
 location lSpawnI=GetLocation(GetObjectByTag("wp_cmnrspwn109"));
 location lSpawnJ=GetLocation(GetObjectByTag("wp_cmnrspwn110"));
 location lSpawnK=GetLocation(GetObjectByTag("wp_cmnrspwn111"));
 location lSpawnL=GetLocation(GetObjectByTag("wp_cmnrspwn112"));
 location lSpawnM=GetLocation(GetObjectByTag("wp_cmnrspwn113"));
 location lSpawnN=GetLocation(GetObjectByTag("wp_cmnrspwn114"));
 location lSpawnO=GetLocation(GetObjectByTag("wp_cmnrspwn115"));
 location lSpawnP=GetLocation(GetObjectByTag("wp_cmnrspwn116"));
 object oCommoner=GetNearestObjectByTag("commoner001",oReference,1);
 int nRemoveA;
 int nRemoveB=1;
 object oIzado=GetObjectByTag("izado001");
 int nDoneB=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 location lDumpA=GetLocation(GetObjectByTag("wp_nashkel005"));
 location lDumpB=GetLocation(GetObjectByTag("wp_nashkel006"));
 object oAnimal=GetAssociate(ASSOCIATE_TYPE_ANIMALCOMPANION, oPC);
 object oFamiliar=GetAssociate(ASSOCIATE_TYPE_FAMILIAR, oPC);
 object oDominated=GetAssociate(ASSOCIATE_TYPE_DOMINATED, oPC);
 object oSummoned=GetAssociate(ASSOCIATE_TYPE_SUMMONED, oPC);
 object oZSummon=GetAssociate(ASSOCIATE_TYPE_SUMMONED,GetObjectByTag("zarala001"));
 /*Tithe quest stuff
 int nTithe=GetLocalInt(GetModule(),"TITHEDONE");
 int nCleric=GetLevelByClass(CLASS_TYPE_CLERIC,oPC);
 location lTithe=GetLocation(GetObjectByTag("wp_return_collector001"));
 int nAlign=GetAlignmentGoodEvil(oPC);

 if (nTithe < 1 && nCleric > 1)
  {
   if (nAlign==ALIGNMENT_GOOD)
    CreateObject(OBJECT_TYPE_CREATURE,"collector001",lTithe,TRUE);

   else if (nAlign==ALIGNMENT_EVIL)
    CreateObject(OBJECT_TYPE_CREATURE,"collector002",lTithe,TRUE);

   else
    CreateObject(OBJECT_TYPE_CREATURE,"collector003",lTithe,TRUE);

   SetLocalInt(GetModule(),"TITHEDONE",1);
  }*/

 if (!GetIsPC(oPC))
  return;

 if (nWeather==WEATHER_RAIN && nSkybox==SKYBOX_GRASS_CLEAR)
  {
   SetSkyBox(SKYBOX_GRASS_STORM,oArea);
  }

 else if (nSkybox != SKYBOX_GRASS_CLEAR)
  {
   SetSkyBox(SKYBOX_GRASS_CLEAR,oArea);
  }

 if (!GetIsNight() && nDoneA==FALSE)
  {
   CreateObject(OBJECT_TYPE_CREATURE,"commoner001",lSpawnA);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner002",lSpawnB);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner001",lSpawnC);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner002",lSpawnD);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner001",lSpawnE);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner001",lSpawnF);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner002",lSpawnG);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner001",lSpawnH);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner001",lSpawnI);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner001",lSpawnJ);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner001",lSpawnK);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner001",lSpawnL);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner002",lSpawnM);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner001",lSpawnN);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner002",lSpawnO);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner001",lSpawnP);

   SetLocalInt(OBJECT_SELF,"SPAWNDONE",TRUE);
  }

 if (GetIsNight() && nDoneA==TRUE)
  {
   for (nRemoveA=1; nRemoveA <=16; nRemoveA++)
    {
     DestroyObject(oCommoner);
     nRemoveB++;
     oCommoner=GetNearestObjectByTag("commoner001",oReference,nRemoveB);
    }

   SetLocalInt(OBJECT_SELF,"SPAWNDONE",FALSE);
  }

 if (nDoneB==FALSE)
  {
   SetCutsceneMode(oPC);
   DelayCommand(2.0,AssignCommand(oPC,ActionMoveToObject(oIzado,TRUE)));
   DelayCommand(2.0,AssignCommand(oPC,ActionStartConversation(oIzado)));
   DelayCommand(5.0,SetCutsceneMode(oPC,FALSE));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsObjectValid(oAnimal))
    {
     AssignCommand(oAnimal,JumpToLocation(lDumpA));
     SetAssociateState(NW_ASC_MODE_STAND_GROUND,TRUE,oAnimal);
    }

   if (GetIsObjectValid(oFamiliar))
    {
     AssignCommand(oFamiliar,JumpToLocation(lDumpA));
     SetAssociateState(NW_ASC_MODE_STAND_GROUND,TRUE,oFamiliar);
    }

   if (GetIsObjectValid(oDominated))
    {
     AssignCommand(oDominated,JumpToLocation(lDumpA));
     SetAssociateState(NW_ASC_MODE_STAND_GROUND,TRUE,oDominated);
    }

   if (GetIsObjectValid(oSummoned))
    {
     AssignCommand(oSummoned,JumpToLocation(lDumpA));
     SetAssociateState(NW_ASC_MODE_STAND_GROUND,TRUE,oSummoned);
    }

   if (GetIsObjectValid(oZSummon))
    {
     AssignCommand(oZSummon,JumpToLocation(lDumpB));
     SetAssociateState(NW_ASC_MODE_STAND_GROUND,TRUE,oZSummon);
    }
  }
}
