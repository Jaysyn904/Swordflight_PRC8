void main()
{
 object oPC=GetEnteringObject();
 string sMessage=GetLocalString(OBJECT_SELF,"MYMESSAGE");
 object oZar=GetObjectByTag("zarala001");

 if (GetIsPC(oPC) && GetEncounterActive(OBJECT_SELF) && !GetIsDead(oZar))
  {
   AssignCommand(oZar,SpeakString("That orb is what's enhancing the portal. It needs to be destroyed."));
  }
}
