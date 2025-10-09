void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 AssignCommand(oPC,SpeakString("You come across a battle fought between Gnolls and Minotaurs."));
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
