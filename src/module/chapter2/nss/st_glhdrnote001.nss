void main()
{
 object oPC=GetEnteringObject();
 object oGuard=GetNearestObjectByTag("guard101");
 int nQuest=GetLocalInt(GetModule(),"MAINQUEST");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (nQuest==4 && nDone==FALSE)
  {
   AssignCommand(oGuard,SpeakString("If you're looking for Pasha Galhadr, he's waiting for you in the main hall."));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
