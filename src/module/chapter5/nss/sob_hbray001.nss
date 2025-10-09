void main()
{
 object oPort=GetObjectByTag("pl_yngoport001");
 effect eBeam=EffectBeam(VFX_BEAM_ODD,OBJECT_SELF,BODY_NODE_CHEST);
 object oPC=GetFirstPC();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_abyssD");

 if (nQuest < 3)
  ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBeam,oPort,3.0);
}
