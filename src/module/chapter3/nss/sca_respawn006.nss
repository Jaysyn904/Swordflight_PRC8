void main()
{
 object oPC=GetPCSpeaker();
 object oZar=GetObjectByTag("zarala001");
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_airbattle");
 effect eVisA=EffectVisualEffect(VFX_IMP_HOLY_AID);
 effect eVisB=EffectVisualEffect(VFX_FNF_LOS_NORMAL_20);
 int nLevel=GetHitDice(oPC);
 //int nBonus=(8000/nLevel)+d100();
 int nReward=(nLevel*1000); //+nBonus;
 object oPort=GetObjectByTag("pl_portair003");

 if (nQuest > 2)
  {
   AddJournalQuestEntry("j_airbattle",5,oPC);
   SetLocalInt(oPort,"PCTALK",0);
  }

 else
  {
   AddJournalQuestEntry("j_airbattle",4,oPC);
  }

 GiveXPToCreature(oPC,nReward);
 FloatingTextStringOnCreature("You have been infused with knowledge and power, the equivalent of much adventuring experience.",oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisA,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisA,oZar);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVisB,GetLocation(OBJECT_SELF));
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
