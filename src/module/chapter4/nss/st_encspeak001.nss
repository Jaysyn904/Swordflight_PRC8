void main()
{
 object oPC=GetEnteringObject();
 string sMessage=GetLocalString(OBJECT_SELF,"MYMESSAGE");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (GetIsPC(oPC) && GetEncounterActive(OBJECT_SELF) && nDone==FALSE)
  {
   FloatingTextStringOnCreature(sMessage,oPC);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
