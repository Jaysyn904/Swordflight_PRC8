void main()
{
 effect eSong=EffectVisualEffect(VFX_DUR_BARD_SONG);
 object oZar=GetObjectByTag("zarala001");
 int nZar=GetLocalInt(GetModule(),"ZARPLOT");

 if (nZar < 1 && !GetIsInCombat(oZar) && !IsInConversation(oZar))
  {
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eSong,oZar,2.0);
  }
}
