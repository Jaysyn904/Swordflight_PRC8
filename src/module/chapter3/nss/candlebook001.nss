//player acquires quest book
//based on x2_it_example

#include "x2_inc_switches"
#include "prc_class_const"

void main()
{
    int nEvent =GetUserDefinedItemEventNumber();
    object oPC;
    object oItem;


    if (nEvent == X2_ITEM_EVENT_ACQUIRE)
    {
     oPC=GetModuleItemAcquiredBy();
     oItem=GetModuleItemAcquired();
     object oMod=GetModule();
     int nXP=GetJournalQuestExperience("j_book");
     int nAsc=GetAssociateType(oPC);
     float fQuest=GetLocalFloat(oMod,"MAINQUEST");

     if (nAsc != ASSOCIATE_TYPE_NONE)
      {
       oPC=GetMaster(oPC);
      }

     int nArcA = GetLevelByClass(CLASS_TYPE_WIZARD, oPC)
				+GetLevelByClass(CLASS_TYPE_PALEMASTER, oPC);
				
     int nArcB = GetLevelByClass(CLASS_TYPE_BARD, oPC)
				+GetLevelByClass(CLASS_TYPE_SORCERER, oPC)	 
				+GetLevelByClass(CLASS_TYPE_BEGUILER, oPC)
				+GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER, oPC)
				+GetLevelByClass(CLASS_TYPE_DUSKBLADE, oPC)
				+GetLevelByClass(CLASS_TYPE_HEXBLADE, oPC)
				+GetLevelByClass(CLASS_TYPE_WARMAGE, oPC)
				+GetLevelByClass(CLASS_TYPE_WARLOCK, oPC)
				+GetLevelByClass(CLASS_TYPE_DRAGONFIRE_ADEPT, oPC)
				+GetLevelByClass(CLASS_TYPE_SHADOWCASTER, oPC);
	 
     //int nUmd=GetSkillRank(SKILL_USE_MAGIC_DEVICE,oPC,TRUE);
     //int nSpcft=GetSkillRank(SKILL_SPELLCRAFT,oPC,TRUE);
     int nLevel=GetHitDice(oPC);
     int nBonusA=(nArcA*1000)+(nArcB*900);//+(nUmd*25)+(nSpcft*25)+100;
     int nLore=GetSkillRank(SKILL_LORE,oPC,TRUE);
     int nInt=GetAbilityModifier(ABILITY_INTELLIGENCE,oPC);

     if (nInt < 1)
      nInt=1;

     if (nLore < 1)
      nLore=1;

     int nBonusB=nLore*10;

     if (!GetIsPC(oPC))
      return;

     if (fQuest > 2.2)
      return;

     AddJournalQuestEntry("j_book",8,oPC);
     FloatingTextStringOnCreature("You have acquired a book valuable enough to give entrance to Candlekeep.",oPC,TRUE);
     GiveXPToCreature(oPC,nXP);
     SetLocalFloat(oMod,"MAINQUEST",2.3);

     if (GetLocalInt(oMod,"ELFBOOKQUEST")==1)
      {
       SendMessageToPC(oPC,"This book is a significant source of knowledge concerning the arts of magic, especially valuable to mages.");
       SendMessageToPC(oPC,"Arcane caster XP bonus for this book:");
       GiveXPToCreature(oPC,nBonusA/nLevel);
       SetLocalInt(oMod,"ELFBOOKQUEST",2);
      }

     else if (GetLocalInt(oMod,"HUMANBOOKQUEST")==1)
      {
       SendMessageToPC(oPC,"This book is a significant find for anyone interested in historical lore.");
       SendMessageToPC(oPC,"Loremaster XP bonus for this book:");
       GiveXPToCreature(oPC,nBonusB);
       SetLocalInt(oMod,"HUMANBOOKQUEST",2);
      }

    else if (GetLocalInt(oMod,"ORCBOOKQUEST")==1)
      {
       SendMessageToPC(oPC,"This book is a significant find for anyone interested in historical lore.");
       SendMessageToPC(oPC,"Loremaster XP bonus for this book:");
       GiveXPToCreature(oPC,nBonusB);
       SetLocalInt(oMod,"ORCBOOKQUEST",2);
      }

    else if (GetLocalInt(oMod,"DWARFBOOKQUEST")==1)
      {
       SendMessageToPC(oPC,"This book is a significant find for anyone interested in historical lore.");
       SendMessageToPC(oPC,"Loremaster XP bonus for this book:");
       GiveXPToCreature(oPC,nBonusB);
       SetLocalInt(oMod,"DWARFBOOKQUEST",2);
      }

    else if (GetLocalInt(oMod,"GNOMEBOOKQUEST")==1)
      {
       SendMessageToPC(oPC,"This book is a significant source of knowledge concerning the arts of magic, especially valuable to mages.");
       SendMessageToPC(oPC,"Arcane caster XP bonus for this book:");
       GiveXPToCreature(oPC,nBonusA/nLevel);
       SendMessageToPC(oPC,"It also contains much of interest to gnomes, especially intelligent students of technology.");
       SendMessageToPC(oPC,"Additonal Gnome XP bonus for intelligence:");
       GiveXPToCreature(oPC,(nInt*100)/nLevel);
       SetLocalInt(oMod,"GNOMEBOOKQUEST",2);
      }

     else if (GetLocalInt(oMod,"HALFLINGBOOKQUEST")==1)
      {
       SendMessageToPC(oPC,"This book is a significant find for anyone interested in historical lore.");
       SendMessageToPC(oPC,"Loremaster XP bonus for this book:");
       GiveXPToCreature(oPC,nBonusB);
       SetLocalInt(oMod,"HALFLINGBOOKQUEST",2);
      }
    }
}
