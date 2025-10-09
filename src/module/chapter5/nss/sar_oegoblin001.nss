void main()
{
 object oEnter=GetEnteringObject();
 int nType=GetObjectType(oEnter);
 object oAreaA=GetObjectByTag("ar_sharpwood002");//OBJECT_SELF;
 int nWeather=GetWeather(oAreaA);
 object oAreaB=OBJECT_SELF;
 int nDone=GetLocalInt(oAreaB,"ONCEDONE");
 object oAxeA=GetItemInSlot(INVENTORY_SLOT_ARMS,oEnter);
 object oAxeB=GetFirstItemInInventory(oEnter);

 if (nType != OBJECT_TYPE_CREATURE)
  return;

 if (GetIsPC(oEnter))
  {
   if (nWeather==WEATHER_RAIN)
    {
     SetWeather(oAreaB,WEATHER_RAIN);
     SetSkyBox(SKYBOX_GRASS_STORM,oAreaB);
    }

   else
    {
     SetWeather(oAreaB,WEATHER_CLEAR);
     SetSkyBox(SKYBOX_GRASS_CLEAR,oAreaB);
    }
  }

 if (GetIsPC(oEnter) &&nDone==FALSE)
  {
   ExploreAreaForPlayer(oAreaB,oEnter,TRUE);
   SetLocalInt(oAreaB,"ONCEDONE",TRUE);
  }
}
