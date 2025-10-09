void main()
{
 object oPC=GetFirstPC();
 effect eVisA=EffectVisualEffect(VFX_FNF_SUMMON_GATE);
 effect eVisB=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_3);
 location lSelf=GetLocation(OBJECT_SELF);
 int nXP=GetJournalQuestExperience("j_tkeep");
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nTalk < 1)
  return;

 SetLocalInt(OBJECT_SELF,"PCTALK",2);
 AddJournalQuestEntry("j_tkeep",5,oPC);
 GiveXPToCreature(oPC,nXP);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVisA,lSelf);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVisB,lSelf);
 DestroyObject(OBJECT_SELF,3.5);
}
