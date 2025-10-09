void main()
{
 object oPC=GetPCSpeaker();
 location lShow=GetLocation(GetNearestObjectByTag("wp_cntrlshow001"));
 effect eVisA=EffectVisualEffect(VFX_FNF_DISPEL_GREATER);
 effect eVisB=EffectVisualEffect(VFX_FNF_HOWL_ODD);
 effect eVisC=EffectVisualEffect(VFX_FNF_LOS_EVIL_20);
 int nDone=GetLocalInt(OBJECT_SELF,"SHOWDONE");

 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVisA,lShow);
 DelayCommand(1.5,ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVisB,lShow));
 DelayCommand(3.5,ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVisC,lShow));

 if (nDone==FALSE)
  {
   GiveXPToCreature(oPC,8+d6());
   SetLocalInt(OBJECT_SELF,"SHOWDONE",TRUE);
  }
}
