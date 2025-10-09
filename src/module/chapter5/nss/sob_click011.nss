void main()
{
 object oPC=GetClickingObject();
 int nQuest=GetLocalInt(GetModule(),"DRAGONQUEST");

 if (nQuest < 1)
  SpeakString("You should talk to Semu Naraka before proceeding further.");

 else if (nQuest > 2 && nQuest < 5)
  SpeakString("The way down is blocked");

 else
  ExecuteScript("nw_g0_transition",OBJECT_SELF);
}
