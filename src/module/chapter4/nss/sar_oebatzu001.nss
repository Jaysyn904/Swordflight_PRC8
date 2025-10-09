void main()
{
 object oPC=GetEnteringObject();
 int nAlign=GetAlignmentGoodEvil(oPC);
 int nDoneA=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nDoneB=GetLocalInt(OBJECT_SELF,"ONCEDONE2");
 object oCntrl=GetObjectByTag("pl_batzu001");


 if (!GetIsPC(oPC))
  return;

 if (nAlign==ALIGNMENT_GOOD && nDoneA==FALSE)
  {
   SignalEvent(OBJECT_SELF,EventUserDefined(100));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

 if (nDoneB==FALSE)
  {
   SignalEvent(oCntrl,EventUserDefined(100));
   SetLocalInt(OBJECT_SELF,"ONCEDONE2",TRUE);
  }
}
