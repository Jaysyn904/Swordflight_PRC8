void main()
{
 object oPC=GetEnteringObject();
 object oBaseArea=GetObjectByTag("mirforest001");
 object oSelf=OBJECT_SELF;
 int nWeather=GetWeather(oBaseArea);
 //int nQuest=GetLocalInt(GetModule(),"GOBLINQUEST");
 //int nDone=GetLocalInt(oSelf,"ONCEDONE");
 object oDryadA=GetObjectByTag("dryad101");
 object oDryadB=GetObjectByTag("dryad102");
 object oDryadC=GetObjectByTag("dryad103");
 object oDryadD=GetObjectByTag("dryad104");
 object oDryadE=GetObjectByTag("dryad105");
 int nDone=GetLocalInt(OBJECT_SELF,"SETDONE");

 if (!GetIsPC(oPC))
  return;

 if (nWeather==WEATHER_RAIN)
  {
   SetWeather(oSelf,WEATHER_RAIN);
  }

 else
  {
   SetWeather(oSelf,WEATHER_CLEAR);
  }

 if (nDone==FALSE)
  {
   SetIsTemporaryEnemy(oPC,oDryadA);
   SetIsTemporaryEnemy(oPC,oDryadB);
   SetIsTemporaryEnemy(oPC,oDryadC);
   SetIsTemporaryEnemy(oPC,oDryadD);
   SetIsTemporaryEnemy(oPC,oDryadE);
   SetLocalInt(OBJECT_SELF,"SETDONE",TRUE);
  }
}
