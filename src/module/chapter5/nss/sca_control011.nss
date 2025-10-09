void main()
{
 object oPC=GetPCSpeaker();
 location lShow=GetLocation(GetObjectByTag("pl_tombd004"));
 effect eVisA=EffectVisualEffect(VFX_FNF_MASS_MIND_AFFECTING);
 effect eVisB=EffectVisualEffect(VFX_FNF_HOWL_ODD);
 effect eVisC=EffectVisualEffect(VFX_FNF_LOS_EVIL_20);
 int nDone=GetLocalInt(OBJECT_SELF,"SHOWDONE");
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS")+1;

 SetLocalInt(OBJECT_SELF,"ATTEMPTS",nTry);

 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVisA,lShow);
 DelayCommand(1.5,ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVisB,lShow));
 DelayCommand(3.5,ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVisC,lShow));

 if (nDone==FALSE)
  {
   GiveXPToCreature(oPC,8+d6());
   SetLocalInt(OBJECT_SELF,"SHOWDONE",TRUE);
  }
}
