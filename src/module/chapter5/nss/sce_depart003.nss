void main()
{
 object oPC=GetFirstPC();
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_3);
 location lSelf=GetLocation(OBJECT_SELF);
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nTalk==2)
  {
   SpeakString("Telumar teleports away.");
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSelf);
   SetPlotFlag(OBJECT_SELF,FALSE);
   DestroyObject(OBJECT_SELF,2.5);
  }
}
