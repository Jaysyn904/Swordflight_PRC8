void main()
{
 object oPC=GetEnteringObject();
 object oOgre=GetObjectByTag("ogre104");
 effect eStone=EffectPetrify();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (!GetIsPC(oPC))
  return;

 if (nDone==FALSE)
  {
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eStone,oOgre);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
