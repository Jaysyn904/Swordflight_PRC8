void main()
{
 object oPC=GetEnteringObject();
 string sMessage=GetLocalString(OBJECT_SELF,"MYMESSAGE");

 if (GetIsPC(oPC) && GetEncounterActive(OBJECT_SELF))
  {
   FloatingTextStringOnCreature(sMessage,oPC);
  }
}
