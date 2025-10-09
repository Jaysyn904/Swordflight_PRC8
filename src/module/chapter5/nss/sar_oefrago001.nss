void main()
{
 object oPC=GetEnteringObject();
 object oArea=OBJECT_SELF;
 int nWeather=GetWeather(oArea);
 int nSkybox=GetSkyBox(oArea);
 location lFrago=GetLocation(GetObjectByTag("wp_frago002"));
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");
 int nDone=GetLocalInt(oArea,"ONCEDONE");
 object oZar=GetObjectByTag("zarala001");
 int nXP=GetJournalQuestExperience("j_vitiare");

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


 if (fQuest < 2.2)
  {
   DelayCommand(4.0,FloatingTextStringOnCreature("You have located the landmark where Frago Hedgethorn sometimes meets his customers, but he is not at it right now. You will have to try again some other time.",oPC));

   if (nDone < 1)
    {
     GiveXPToCreature(oPC,nXP/6);
     SetLocalInt(oArea,"ONCEDONE",1);
    }

   if (GetAssociateType(oZar)==ASSOCIATE_TYPE_HENCHMAN)
    DelayCommand(5.0,AssignCommand(oZar,SpeakString("It would be too convenient if we could find Vitiare and get our gold back before going off and dealing with that dragon, wouldn't it?")));
  }

 else if (nDone < 2)
  {
   CreateObject(OBJECT_TYPE_CREATURE,"frago001",lFrago);
   SetLocalInt(oArea,"ONCEDONE",2);
  }
}
