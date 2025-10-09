//alerts PC that he would be well-advised to look for a secret door (for those of critical importance).
void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (GetIsPC(oPC) && nDone==FALSE)
  {
   AssignCommand(oPC,SpeakString("Have you reached a dead end? Perhaps you should search your surroundings carefully."));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
