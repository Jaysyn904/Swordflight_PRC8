void main()
{
 object oMod=GetModule();
 effect eVis=EffectVisualEffect(VFX_IMP_KNOCK);

 SetLocalInt(oMod,"BASERSPWNLIMIT",36);
 SetLocalInt(oMod,"BASERSPWNPEN",25);
 SetLocked(OBJECT_SELF,FALSE);

 if (GetLocalInt(OBJECT_SELF,"ONCEDONE")==FALSE)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,OBJECT_SELF);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
