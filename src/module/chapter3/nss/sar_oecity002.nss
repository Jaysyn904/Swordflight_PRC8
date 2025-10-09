//Set Weather & arrange to have some commoners milling about during the day, but not at night.

#include "prc_class_const"

void main()
{
 object oPC=GetEnteringObject();
 object oBaseArea=GetObjectByTag("ar_zazspur001");
 object oSelf=OBJECT_SELF;
 int nWeather=GetWeather(oBaseArea);
 int nSkybox=GetSkyBox(oSelf);
 int nDone=GetLocalInt(OBJECT_SELF,"SPAWNDONE");
 object oReference=GetObjectByTag("wp_merchant001");
 location lSpawnA=GetLocation(GetObjectByTag("wp_cmnrspwn201"));
 location lSpawnB=GetLocation(GetObjectByTag("wp_cmnrspwn202"));
 location lSpawnC=GetLocation(GetObjectByTag("wp_cmnrspwn203"));
 location lSpawnD=GetLocation(GetObjectByTag("wp_cmnrspwn204"));
 location lSpawnE=GetLocation(GetObjectByTag("wp_cmnrspwn205"));
 location lSpawnF=GetLocation(GetObjectByTag("wp_cmnrspwn206"));
 location lSpawnG=GetLocation(GetObjectByTag("wp_cmnrspwn207"));
 location lSpawnH=GetLocation(GetObjectByTag("wp_cmnrspwn208"));
 location lSpawnI=GetLocation(GetObjectByTag("wp_cmnrspwn209"));
 location lSpawnJ=GetLocation(GetObjectByTag("wp_cmnrspwn210"));
 location lSpawnK=GetLocation(GetObjectByTag("wp_cmnrspwn211"));
 location lSpawnL=GetLocation(GetObjectByTag("wp_cmnrspwn212"));
 location lSpawnM=GetLocation(GetObjectByTag("wp_cmnrspwn213"));
 location lSpawnN=GetLocation(GetObjectByTag("wp_cmnrspwn214"));
 location lSpawnO=GetLocation(GetObjectByTag("wp_cmnrspwn215"));
 location lSpawnP=GetLocation(GetObjectByTag("wp_cmnrspwn216"));
 location lSpawnQ=GetLocation(oReference);
 location lSpawnR=GetLocation(GetObjectByTag("wp_merchant002"));
 location lSpawnS=GetLocation(GetObjectByTag("wp_merchant003"));
 location lSpawnT=GetLocation(GetObjectByTag("wp_merchant004"));
 location lSpawnU=GetLocation(GetObjectByTag("wp_cmnrspwn217"));
 location lSpawnV=GetLocation(GetObjectByTag("wp_cmnrspwn218"));
 location lSpawnW=GetLocation(GetObjectByTag("wp_cmnrspwn219"));
 object oCommoner=GetNearestObjectByTag("commoner001",oReference,1);
 int nRemoveA;
 int nRemoveB=1;
 //Tithe quest stuff
 int nTithe=GetLocalInt(GetModule(),"TITHEDONE");
 int nCleric=GetLevelByClass(CLASS_TYPE_CLERIC, oPC)
			+GetLevelByClass(CLASS_TYPE_ARCHIVIST, oPC)
			+GetLevelByClass(CLASS_TYPE_FAVOURED_SOUL, oPC)
			+GetLevelByClass(CLASS_TYPE_HEALER, oPC);
 location lTithe=GetLocation(GetObjectByTag("wp_return_collector001"));
 int nAlign=GetAlignmentGoodEvil(oPC);

 if (!GetIsPC(oPC))
  return;

 if (nTithe < 1 && nCleric > 1)
  {
   if (nAlign==ALIGNMENT_GOOD)
    CreateObject(OBJECT_TYPE_CREATURE,"collector001",lTithe,TRUE);

   else if (nAlign==ALIGNMENT_EVIL)
    CreateObject(OBJECT_TYPE_CREATURE,"collector002",lTithe,TRUE);

   else
    CreateObject(OBJECT_TYPE_CREATURE,"collector003",lTithe,TRUE);

   SetLocalInt(GetModule(),"TITHEDONE",1);
  }

 if (nWeather==WEATHER_RAIN)
  {
   SetWeather(oSelf,WEATHER_RAIN);
   SetSkyBox(SKYBOX_GRASS_STORM,oSelf);
  }

 else
  {
   SetWeather(oSelf,WEATHER_CLEAR);
   SetSkyBox(SKYBOX_GRASS_CLEAR,oSelf);
  }

 if (!GetIsNight() && nDone==FALSE)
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
   CreateObject(OBJECT_TYPE_CREATURE,"merchant001",lSpawnQ);
   CreateObject(OBJECT_TYPE_CREATURE,"merchant002",lSpawnR);
   CreateObject(OBJECT_TYPE_CREATURE,"merchant003",lSpawnS);
   CreateObject(OBJECT_TYPE_CREATURE,"merchant004",lSpawnT);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner002",lSpawnU);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner001",lSpawnV);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner002",lSpawnW);

   SetLocalInt(OBJECT_SELF,"SPAWNDONE",TRUE);
  }

 if (GetIsNight() && nDone==TRUE)
  {
   for (nRemoveA=1; nRemoveA <=19; nRemoveA++)
    {
     DestroyObject(oCommoner);
     nRemoveB++;
     oCommoner=GetNearestObjectByTag("commoner001",oReference,nRemoveB);
    }

   DestroyObject(GetObjectByTag("merchant001"));
   DestroyObject(GetObjectByTag("merchant002"));
   DestroyObject(GetObjectByTag("merchant003"));
   DestroyObject(GetObjectByTag("merchant004"));
   SetLocalInt(OBJECT_SELF,"SPAWNDONE",FALSE);
  }
}
