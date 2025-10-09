#include "prc_class_const"

void main()
{
 object oPC=GetPCSpeaker();
 object oRobe=GetItemPossessedBy(oPC,"redwizrobe001");
 int nXP=GetJournalQuestExperience("j_redwizard");
 
 int nArc = GetLevelByClass(CLASS_TYPE_BARD, oPC)
			+GetLevelByClass(CLASS_TYPE_SORCERER, oPC)	 
			+GetLevelByClass(CLASS_TYPE_BEGUILER, oPC)
			+GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER, oPC)
			+GetLevelByClass(CLASS_TYPE_DUSKBLADE, oPC)
			+GetLevelByClass(CLASS_TYPE_HEXBLADE, oPC)
			+GetLevelByClass(CLASS_TYPE_WARMAGE, oPC)
			+GetLevelByClass(CLASS_TYPE_SHADOWCASTER, oPC)
			+GetLevelByClass(CLASS_TYPE_WIZARD, oPC);
 
 int nNat = GetLevelByClass(CLASS_TYPE_DRUID, oPC)
			+GetLevelByClass(CLASS_TYPE_SHAMAN, oPC)
			+GetLevelByClass(CLASS_TYPE_TOTEMIST, oPC)
			+GetLevelByClass(CLASS_TYPE_RANGER, oPC);
			
 int nClr = GetLevelByClass(CLASS_TYPE_CLERIC, oPC) 
			+GetLevelByClass(CLASS_TYPE_ARCHIVIST, oPC)
			+GetLevelByClass(CLASS_TYPE_FAVOURED_SOUL, oPC)
			+GetLevelByClass(CLASS_TYPE_HEALER, oPC)
			+GetLevelByClass(CLASS_TYPE_SOHEI, oPC);
 
 int nPal = GetLevelByClass(CLASS_TYPE_PALADIN,oPC); 

 if (oRobe==OBJECT_INVALID)
  {
   ActionPauseConversation();
   SpeakString("You said you had it. Where is it?");
  }

 else
  {
   DestroyObject(oRobe);
   GiveXPToCreature(oPC,nXP);
   GiveGoldToCreature(oPC,3000);
   SetLocalInt(OBJECT_SELF,"PCTALK",3);

   if (nArc >= 1)
    CreateItemOnObject("thunderrod001",oPC);

   else if (nNat >= 1)
    CreateItemOnObject("wildwprod002",oPC);

   else if (nClr+nPal >= 1 && GetAlignmentGoodEvil(oPC) != ALIGNMENT_EVIL)
    CreateItemOnObject("divstrikewand001",oPC);

   else if (nClr >= 1)
     CreateItemOnObject("stormrod001",oPC);

   else
    CreateItemOnObject("nw_wmgmrd005", GetPCSpeaker(), 1);
  }
}
