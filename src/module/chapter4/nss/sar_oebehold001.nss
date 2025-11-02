void main()
{
 object oPC=GetEnteringObject();
 object oSchnab=GetObjectByTag("schnabar001");
 effect eStone=EffectPetrify();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eStone,oSchnab);
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
