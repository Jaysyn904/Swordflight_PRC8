void main()
{
 object oPC=GetEnteringObject();
 int nAlign=GetAlignmentGoodEvil(oPC);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oCntrlA=GetObjectByTag("pl_celestial003");
 object oCntrlB=GetObjectByTag("pl_batzu003");

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 if (nAlign==ALIGNMENT_EVIL)
  {
   AdjustReputation(oPC,oCntrlA,-100);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

 if (nAlign==ALIGNMENT_GOOD)
  {
   AdjustReputation(oPC,oCntrlB,-100);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
