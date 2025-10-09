void main()
{
 object oPC=GetLastUsedBy();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 string sZapper=GetLocalString(OBJECT_SELF,"MYZAPPER");
 object oZapper=GetNearestObjectByTag(sZapper);
 int nActive=GetLocalInt(oZapper,"ACTIVE");

 if (nActive==TRUE)
  {
   SetLocalInt(oZapper,"ACTIVE",FALSE);
   PlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
   SpeakString("This shuts down the device blasting out cold rays.");
  }

 else
  {
   SetLocalInt(oZapper,"ACTIVE",TRUE);
   PlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
   SpeakString("This reactivates the device blasting out cold rays.");
   DelayCommand(2.0,ExecuteScript("st_trapmsl006",oZapper));
  }

 if (nDone==FALSE)
  {
   GiveXPToCreature(oPC,50);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
