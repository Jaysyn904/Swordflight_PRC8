void main()
{
 object oPC=GetFirstPC();
 int nSpell=GetLastSpell();
 object oPortA=OBJECT_SELF;
 object oPortB=GetObjectByTag("pl_portair001");
 object oPortC=GetObjectByTag("pl_portair003");
 effect eVis=EffectVisualEffect(VFX_FNF_DISPEL);
 int nXP=GetJournalQuestExperience("j_airbattle");
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_airbattle");

 if (nSpell==SPELL_GUST_OF_WIND)
  {
   if (nQuest > 3)
    {
     AddJournalQuestEntry("j_airbattle",5,oPC);
     SetLocalInt(oPortC,"PCTALK",0);
    }

   else
    {
     AddJournalQuestEntry("j_airbattle",3,oPC);
    }

   GiveXPToCreature(oPC,nXP/2);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,GetLocation(oPortA));
   DestroyObject(oPortB);
   DestroyObject(oPortA);
  }

 else
  {
   SpeakString("This spell seems to have no effect on the portal. Perhaps you should try something else.");
  }
}
