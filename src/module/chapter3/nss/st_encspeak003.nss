void main()
{
 object oPC=GetEnteringObject();
 object oBandit=GetNearestObjectByTag("bandit008");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (!GetIsPC(oPC))
  return;

 if (nDone==FALSE)
  {
   AssignCommand(oBandit,SpeakOneLinerConversation());
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
