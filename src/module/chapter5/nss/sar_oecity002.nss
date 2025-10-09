//Set Weather & arrange to have some commoners milling about during the day, but not at night.

void main()
{
 object oPC=GetEnteringObject();
 object oArea=OBJECT_SELF;
 int nWeather=GetWeather(oArea);
 int nSkybox=GetSkyBox(oArea);
 int nDoneA=GetLocalInt(OBJECT_SELF,"SPAWNDONE");
 object oReference=GetObjectByTag("wp_cmnrspwn201");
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
 location lSpawnQ=GetLocation(GetObjectByTag("wp_cmnrspwn217"));
 location lSpawnR=GetLocation(GetObjectByTag("wp_cmnrspwn218"));
 location lSpawnS=GetLocation(GetObjectByTag("wp_cmnrspwn219"));
 location lSpawnT=GetLocation(GetObjectByTag("wp_cmnrspwn220"));
 location lSpawnU=GetLocation(GetObjectByTag("wp_cmnrspwn221"));
 location lSpawnV=GetLocation(GetObjectByTag("wp_cmnrspwn222"));
 location lSpawnW=GetLocation(GetObjectByTag("wp_cmnrspwn223"));
 location lSpawnX=GetLocation(GetObjectByTag("wp_cmnrspwn224"));
 location lSpawnY=GetLocation(GetObjectByTag("wp_cmnrspwn225"));
 location lSpawnZ=GetLocation(GetObjectByTag("wp_cmnrspwn226"));
 object oReader=GetNearestObjectByTag("reader001",oReference,1);
 object oCommoner=GetNearestObjectByTag("commoner006",oReference,1);
 int nRemoveA;
 int nRemoveB=1;
 int nDoneB=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nMurder=GetLocalInt(GetModule(),"MURDERCANDLE")+d3();
 location lPC=GetLocation(oPC);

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
   CreateObject(OBJECT_TYPE_CREATURE,"reader001",lSpawnA);
   CreateObject(OBJECT_TYPE_CREATURE,"reader002",lSpawnB);
   CreateObject(OBJECT_TYPE_CREATURE,"reader001",lSpawnC);
   CreateObject(OBJECT_TYPE_CREATURE,"reader002",lSpawnD);
   CreateObject(OBJECT_TYPE_CREATURE,"reader001",lSpawnE);
   CreateObject(OBJECT_TYPE_CREATURE,"reader001",lSpawnF);
   CreateObject(OBJECT_TYPE_CREATURE,"reader002",lSpawnG);
   CreateObject(OBJECT_TYPE_CREATURE,"reader001",lSpawnH);
   CreateObject(OBJECT_TYPE_CREATURE,"reader001",lSpawnI);
   CreateObject(OBJECT_TYPE_CREATURE,"reader001",lSpawnJ);
   CreateObject(OBJECT_TYPE_CREATURE,"reader001",lSpawnK);
   CreateObject(OBJECT_TYPE_CREATURE,"reader001",lSpawnL);
   CreateObject(OBJECT_TYPE_CREATURE,"reader002",lSpawnM);
   CreateObject(OBJECT_TYPE_CREATURE,"reader001",lSpawnN);
   CreateObject(OBJECT_TYPE_CREATURE,"reader002",lSpawnO);
   CreateObject(OBJECT_TYPE_CREATURE,"reader001",lSpawnP);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner006",lSpawnQ);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner006",lSpawnR);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner006",lSpawnS);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner006",lSpawnT);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner006",lSpawnU);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner006",lSpawnV);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner006",lSpawnW);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner006",lSpawnX);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner006",lSpawnY);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner006",lSpawnZ);

   SetLocalInt(OBJECT_SELF,"SPAWNDONE",TRUE);
  }

 if (GetIsNight() && nDoneA==TRUE)
  {
   for (nRemoveA=1; nRemoveA <=16; nRemoveA++)
    {
     DestroyObject(oReader);
     nRemoveB++;
     oReader=GetNearestObjectByTag("reader001",oReference,nRemoveB);
    }

   for (nRemoveA=1; nRemoveA <=10; nRemoveA++)
    {
     DestroyObject(oCommoner);
     nRemoveB++;
     oCommoner=GetNearestObjectByTag("commoner006",oReference,nRemoveB);
    }

   SetLocalInt(OBJECT_SELF,"SPAWNDONE",FALSE);
  }

 if (nDoneB==FALSE && nMurder > 5)
  {
   CreateObject(OBJECT_TYPE_CREATURE,"miirym001",lPC);
   SendMessageToPC(oPC,"As you step outside, a dragon suddenly descend near you!");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
