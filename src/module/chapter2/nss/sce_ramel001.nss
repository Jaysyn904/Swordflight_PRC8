void main()
{
 object oPC=GetFirstPC();
 object oSelf=OBJECT_SELF;
 int nTalk=GetLocalInt(oSelf,"PCTALK");
 effect ePort=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);
 location lPort=GetLocation(oSelf);
 int nXP=GetJournalQuestExperience("j_zefsword");

 if (nTalk==1)
  {
   AddJournalQuestEntry("j_zefsword",4,oPC);
   SendMessageToPC(oPC,"You have learned much about Zekar, the Sword of Zefad, and the demon Azghulkar.");
   GiveXPToCreature(oPC,nXP/4);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,ePort,lPort);
   SetLocalInt(oSelf,"PCTALK",2);
   DestroyObject(oSelf,1.5);
  }
}
