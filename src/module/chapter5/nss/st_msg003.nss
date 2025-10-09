void main()
{
 object oPC=GetEnteringObject();//GetObjectByTag("kagashvar001");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (GetLocalInt(OBJECT_SELF,"ONCEDONE")==TRUE)
  return;

 if (!GetIsPC(oPC))
  return;

 AssignCommand(oPC,SpeakString("A voice calls out from the center of the chamber: 'The final pillar imprisoning me lies before you. Deactivate it and I shall be free! A path to it is there, though you cannot see it.'"));
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
