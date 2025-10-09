void main()
{
 object oPC=GetLastDisturbed();
 object oItem=GetInventoryDisturbItem();
 string sTag=GetTag(oItem);
 int nDist=GetInventoryDisturbType();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nAsc=GetAssociateType(oPC);
 int nXP=GetJournalQuestExperience("j_kozquest");
 effect eVis=EffectVisualEffect(VFX_IMP_CONFUSION_S);
 effect eConfuse=EffectConfused();
 effect eMind=EffectVisualEffect(VFX_DUR_MIND_AFFECTING_DISABLED);
 effect eLink=EffectLinkEffects(eMind, eConfuse);
 object oZar=GetObjectByTag("zarala001");

 if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_kozquest");

 if (nDist==INVENTORY_DISTURB_TYPE_REMOVED && sTag=="kozahidol001" && nDone==FALSE)
  {
    if (WillSave(oPC,36,SAVING_THROW_TYPE_MIND_SPELLS) < 1)
     {
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
      ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eLink,oPC,30.0);
      SendMessageToPC(oPC,"Proximity to the idol has a disturbing effect on your mind.");
     }

    else
     {
      SendMessageToPC(oPC,"You resist the disturbing effect on your mind caused by proximity to the idol.");
      GiveXPToCreature(oPC,25);
     }

    if (GetAssociateType(oZar)==ASSOCIATE_TYPE_HENCHMAN)
     {
      if (WillSave(oZar,36,SAVING_THROW_TYPE_MIND_SPELLS) < 1)
       {
        ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oZar);
        ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eLink,oZar,30.0);
        SendMessageToPC(oPC,"Proximity to the idol has a disturbing effect on Zarala's mind.");
       }

      else
       {
        SendMessageToPC(oPC,"Zarala resists the disturbing effect on her mind caused by proximity to the idol.");
       }
     }

    if (nQuest==1)
     AddJournalQuestEntry("j_kozquest",3,oPC);

    else
     AddJournalQuestEntry("j_kozquest",4,oPC);

    SendMessageToPC(oPC,"You have recovered the idol of Kozah.");
    GiveXPToCreature(oPC,nXP/3);
    SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
