void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 effect eStone=EffectPetrify();
 object oHookA=GetObjectByTag("hookhorror101");
 object oHookB=GetObjectByTag("hookhorror102");
 object oGrayA=GetObjectByTag("grayrend101");
 object oGrayB=GetObjectByTag("grayrend102");

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eStone,oHookA);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eStone,oHookB);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eStone,oGrayA);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eStone,oGrayB);
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
