void main()
{
 object oPC=GetEnteringObject();
 string sMessage=GetLocalString(OBJECT_SELF,"MYMESSAGE");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 string sTag=GetStringRight(GetTag(OBJECT_SELF),3);
 object oCirc=GetNearestObjectByTag("pl_arccircle"+sTag);

 if (GetIsPC(oPC) && GetEncounterActive(OBJECT_SELF) && nDone==FALSE)
  {
   DestroyObject(oCirc,4.0);
   FloatingTextStringOnCreature(sMessage,oPC);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
