//sob_hbantim001
void main()
{
 effect eFail=EffectSpellFailure();
 effect eVis=EffectVisualEffect(VFX_FNF_HOWL_ODD);
 location lSelf=GetLocation(OBJECT_SELF);
 object oTarget=GetFirstObjectInShape(SHAPE_SPHERE,15.0,lSelf);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 while (GetIsObjectValid(oTarget))
  {
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSelf);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eFail,oTarget,6.0);

   oTarget=GetNextObjectInShape(SHAPE_SPHERE,15.0,lSelf);
  }

 if (nDone==FALSE)
  {
   SpeakString("This device releases a pulse of power that interferes with spellcasting.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
