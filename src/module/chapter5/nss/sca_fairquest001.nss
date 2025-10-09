void main()
{
 object oPC=GetPCSpeaker();
 location lPC=GetLocation(oPC);
 effect eVisA=EffectVisualEffect(VFX_IMP_HOLY_AID);
 effect eVisB=EffectVisualEffect(VFX_FNF_WORD);
 int nXP=GetJournalQuestExperience("j_fairquest");
 object oItem=GetFirstItemInInventory(oPC);
 int nItem=0;

 while (oItem != OBJECT_INVALID)
  {
   if (GetTag(oItem)=="fairquest001")
    {
     nItem=nItem+1;
     DestroyObject(oItem);
    }

   oItem=GetNextItemInInventory(oPC);
  }

 //ActionCastFakeSpellAtObject(SPELL_AID,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisA,oPC);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVisB,lPC);
 GiveXPToCreature(oPC,(nItem*nXP)+1000);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
