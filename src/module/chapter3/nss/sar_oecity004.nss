//Set Weather & arrange to have some commoners milling about during the day, but not at night.

void main()
{
 object oPC=GetEnteringObject();
 object oBaseArea=GetObjectByTag("ar_zazspur001");
 object oSelf=OBJECT_SELF;
 int nWeather=GetWeather(oBaseArea);
 int nSkybox=GetSkyBox(oSelf);
 int nDone=GetLocalInt(OBJECT_SELF,"SPAWNDONE");
 object oReference=GetObjectByTag("wp_zaztrans003");
 location lSpawnA=GetLocation(GetObjectByTag("wp_cmnrspwn401"));
 location lSpawnB=GetLocation(GetObjectByTag("wp_cmnrspwn402"));
 location lSpawnC=GetLocation(GetObjectByTag("wp_cmnrspwn403"));
 location lSpawnD=GetLocation(GetObjectByTag("wp_cmnrspwn404"));
 location lSpawnE=GetLocation(GetObjectByTag("wp_cmnrspwn405"));
 location lSpawnF=GetLocation(GetObjectByTag("wp_cmnrspwn406"));
 object oCommoner=GetNearestObjectByTag("commoner001",oReference,1);
 int nRemoveA;
 int nRemoveB=1;
 object oBoy=GetObjectByTag("child003");

 if (!GetIsPC(oPC))
  return;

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
   CreateObject(OBJECT_TYPE_CREATURE,"merchant011",lSpawnF);
   SetLocalInt(OBJECT_SELF,"SPAWNDONE",TRUE);
  }

 if (GetIsNight() && nDone==TRUE)
  {
   for (nRemoveA=1; nRemoveA <=5; nRemoveA++)
    {
     DestroyObject(oCommoner);
     nRemoveB++;
     oCommoner=GetNearestObjectByTag("commoner001",oReference,nRemoveB);
    }

   DestroyObject(GetObjectByTag("merchant011"));
   SetLocalInt(OBJECT_SELF,"SPAWNDONE",FALSE);
  }

 if (GetLocalInt(oBoy,"PCTALK")==2)
  DestroyObject(oBoy);
}
