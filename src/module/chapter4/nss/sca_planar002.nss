void main()
{
 object oPC=GetPCSpeaker();
 location lPC=GetLocation(oPC);
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);
 int nXP=GetJournalQuestExperience("j_planarB");

 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lPC);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_rwrdchest002",lPC,TRUE);
 AddJournalQuestEntry("j_planarB",3,oPC);
 GiveXPToCreature(oPC,nXP);
 GiveGoldToCreature(oPC,1000);
 SetLocalInt(OBJECT_SELF,"PCTALK",3);
}
