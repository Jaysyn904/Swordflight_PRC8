#include "NW_O2_CONINCLUDE"
#include "prc_class_const"

void main()
{
 object oPC=GetLastOpener();
 int nAsc=GetAssociateType(oPC);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (nAsc != ASSOCIATE_TYPE_NONE)
  {
   oPC=GetMaster(oPC);
  }

 int nWiz = GetLevelByClass(CLASS_TYPE_WIZARD,oPC)
			+GetLevelByClass(CLASS_TYPE_DUSKBLADE,oPC);
			
int nSor = GetLevelByClass(CLASS_TYPE_SORCERER,oPC)
					 +GetLevelByClass(CLASS_TYPE_WARMAGE,oPC)
					 +GetLevelByClass(CLASS_TYPE_SHADOWCASTER,oPC)
					 +GetLevelByClass(CLASS_TYPE_WARLOCK,oPC)
					 +GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER,oPC);
 
 int nBrd = GetLevelByClass(CLASS_TYPE_BARD,oPC)
				+GetLevelByClass(CLASS_TYPE_BEGUILER,oPC)
				+GetLevelByClass(CLASS_TYPE_DRAGONFIRE_ADEPT,oPC)
				+GetLevelByClass(CLASS_TYPE_HEXBLADE,oPC);


 string sArmor=GetTag(GetItemInSlot(INVENTORY_SLOT_CHEST,oPC));

 if (nDone==FALSE)
  {
   if (nBrd >= nWiz && nBrd >= nSor)
    {
     CreateItemOnObject("bardgloves005");

     if (GetStringLeft(sArmor,10)=="jestersuit")
      CreateItemOnObject("jestersuit005");

     else
      CreateItemOnObject("bardarmor005");
    }

   else if (nWiz >= nSor && nWiz >= nBrd)
    {
     CreateItemOnObject("wizrobe003");
     CreateItemOnObject("brainbracers005");
    }

   else if (nSor > 1)
    {
     CreateItemOnObject("sorcrobe005");
     CreateItemOnObject("x2_it_mcloak008"); //Nymph Cloak +6
    }

   else
    {
     CreateItemOnObject("nw_mcloth014");
    }

   if (GetHasFeat(FEAT_BATTLE_TRAINING_VERSUS_REPTILIANS,oPC))
    CreateItemOnObject("illustaff002");

   else
    CreateItemOnObject("evokestaff005");

   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
