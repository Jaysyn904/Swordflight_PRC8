void main()
{
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);
 location lSelf=GetLocation(OBJECT_SELF);
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

 //SetLocalInt(OBJECT_SELF,"PCTALK",nTalk+1);

 if (nTalk > 0)
  {
   SetImmortal(OBJECT_SELF,FALSE);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSelf);
   DestroyObject(OBJECT_SELF,2.5);
  }
}
