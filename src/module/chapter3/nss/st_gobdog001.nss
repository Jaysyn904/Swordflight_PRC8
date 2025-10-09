void main()
{
 object oPC=GetEnteringObject();
 object oGobA=GetObjectByTag("goblin101");
 object oGobB=GetObjectByTag("goblin102");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 if (GetIsObjectValid(oGobA) && !GetIsDead(oGobA) && GetIsObjectValid(oGobB) && !GetIsDead(oGobB))
  {
   AssignCommand(oGobA,SpeakString("We kill beast now?",TALKVOLUME_SHOUT)); //SpeakOneLinerConversation());
   AssignCommand(oGobB,SpeakString("Not sure. What if someone miss, come search?",TALKVOLUME_SHOUT)); //SpeakOneLinerConversation());
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
