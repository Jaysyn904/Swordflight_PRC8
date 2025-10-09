void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (GetIsPC(oPC) && nDone==FALSE)
  {
   AssignCommand(oPC,SpeakString("You notice a trap door on the floor here. Where does it lead?"));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
