void main()
{
 object oPC=GetEnteringObject();
 object oArea=OBJECT_SELF;
 int nDone=GetLocalInt(oArea,"ENTERDONE");
 object oBanshA=GetObjectByTag("banshee101");
 object oBanshB=GetObjectByTag("banshee102");
 object oPillar=GetObjectByTag("pl_elfpillar001");
 object oBaseArea=GetObjectByTag("ar_nrforest004");
 int nWeather=GetWeather(oBaseArea);

 if (!GetIsPC(oPC))
  return;

 int nXP=GetJournalQuestExperience("j_elftower");
 int nReward=nXP/4;

 if (nWeather==WEATHER_RAIN)
  {
   SetWeather(oArea,WEATHER_RAIN);
   SetSkyBox(SKYBOX_GRASS_STORM,oArea);
  }

 else
  {
   SetWeather(oArea,WEATHER_CLEAR);
   SetSkyBox(SKYBOX_GRASS_CLEAR,oArea);
  }

 if (nDone==FALSE)
  {
   GiveXPToCreature(oPC,nReward);
   AddJournalQuestEntry("j_elftower",3,oPC);
   SendMessageToPC(oPC,"Above the tower, you have found remnants of an ancient elven city built in the treetops.");
   SignalEvent(oPillar,EventUserDefined(100));
   SetLocalInt(oArea,"ENTERDONE",TRUE);

   if (GetIsObjectValid(oBanshA))
    DestroyObject(oBanshA);

   if (GetIsObjectValid(oBanshB))
    DestroyObject(oBanshB);
  }
}
