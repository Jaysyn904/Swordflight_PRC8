#include "s_library001"
#include "x0_i0_henchman"
#include "x2_inc_itemprop"
#include "prc_inc_racial"

//Custom Tokens: 100-121 (114 set in sob_destroy001, 113 in sca_reagent001)
void TransferGear(object oTransB, object oTransA)
{
 object oItem;
 int nSlot;

 //remove equipped items and transfer
 for (nSlot=0; nSlot < NUM_INVENTORY_SLOTS; nSlot++)
  {
   oItem = GetItemInSlot(nSlot,oTransB);

   if (GetIsObjectValid(oItem) && GetTag(oItem) != "zararm001" && GetTag(oItem) !="zarcloak001" && GetTag(oItem) !="zarbelt001"
       && GetTag(oItem) != "zarlute001" && GetTag(oItem) != "zarlute002" && GetTag(oItem) != "zefsword002" && GetTag(oItem) != "airgenhide001"
       && GetTag(oItem) != "zefadpkg001" && GetTag(oItem) != "candlebook001")
    {

     if (GetStringLeft(GetTag(oItem),5) != "udrow")
      {
       CopyItem(oItem,oTransA);
      }

     DestroyObject(oItem);
    }
  }

 //transfer remaining inventory
 oItem = GetFirstItemInInventory(oTransB);

 while (GetIsObjectValid(oItem))
  {
   if (GetIsObjectValid(oItem) && GetTag(oItem) != "zararm001" && GetTag(oItem) !="zarcloak001" && GetTag(oItem) !="zarbelt001"
       && GetTag(oItem) != "zarlute001" && GetTag(oItem) != "zarlute002" && GetTag(oItem) != "zefsword002" && GetTag(oItem) != "airgenhide001"
       && GetTag(oItem) != "zefadpkg001" && GetTag(oItem) != "candlebook001")
    {
     if (GetStringLeft(GetTag(oItem),5) != "udrow")
      {
       CopyItem(oItem,oTransA);
      }

     DestroyObject(oItem);
    }

   oItem=GetNextItemInInventory(oTransB);
  }
}

void DestroyGear(object oTrans)
 {
  object oItem;
  int nSlot;

  //destroy equipped items and transfer
 for (nSlot=0; nSlot < NUM_INVENTORY_SLOTS; nSlot++)
  {
   oItem = GetItemInSlot(nSlot,oTrans);

   if (GetIsObjectValid(oItem) && GetTag(oItem) != "zararm001" && GetTag(oItem) !="zarcloak001" && GetTag(oItem) !="zarbelt001"
       && GetTag(oItem) != "zarlute001" && GetTag(oItem) != "zarlute002" && GetTag(oItem) != "zefsword002" && GetTag(oItem) != "airgenhide001"
       && GetTag(oItem) != "zefadpkg001" && GetTag(oItem) != "candlebook001")
    {
     DestroyObject(oItem);
    }
  }

 //destroy remaining inventory
 oItem = GetFirstItemInInventory(oTrans);

 while (GetIsObjectValid(oItem))
  {
   if (GetIsObjectValid(oItem) && GetTag(oItem) != "zararm001" && GetTag(oItem) !="zarcloak001" && GetTag(oItem) !="zarbelt001"
       && GetTag(oItem) != "zarlute001" && GetTag(oItem) != "zarlute002" && GetTag(oItem) != "zefsword002" && GetTag(oItem) != "airgenhide001"
       && GetTag(oItem) != "zefadpkg001" && GetTag(oItem) != "candlebook001")
    {
     DestroyObject(oItem);
    }

   oItem=GetNextItemInInventory(oTrans);
  }
 }

void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nZaralign=GetCampaignInt("SwordflightDB","ZARINFLUENCE1",oPC);
 object oMod=GetModule();
 int nZarstore=GetCampaignInt("SwordflightDB","ZARSTORE",oPC);
 location lZarA=GetLocation(GetObjectByTag("wp_zarala001"));
 location lZarB=GetLocation(GetObjectByTag("wp_zarala002"));
 string sAname=GetAnimalCompanionName(oPC);
 string sFname=GetFamiliarName(oPC);
 object oZarA;
 object oZarB;
 int nRace=MyPRCGetRacialType(oPC);
 int nGold=GetGold(oPC);
 int nHenchDead=GetCampaignInt("SwordflightDB","HENCHCASTDEAD",oPC);
 object oBugle=GetItemPossessedBy(oPC,"henchbugle001");
 object oBook=GetItemPossessedBy(oPC,"candlebook001");
 object oGear;
 int nHistoryA=GetCampaignInt("SwordflightDB","HENCHROGUE",oPC);
 int nHistoryB=GetCampaignInt("SwordflightDB","KHACHSPY",oPC);
 object oOrb=GetItemPossessedBy(oPC,"sathrasorb001");
 
	int nShadow = GetLevelByClass(CLASS_TYPE_ASSASSIN,oPC)
					+GetLevelByClass(CLASS_TYPE_SHADOWDANCER,oPC)
					+GetLevelByClass(CLASS_TYPE_SHADOW_ADEPT,oPC)
					+GetLevelByClass(CLASS_TYPE_SHADOWLORD,oPC)
					+GetLevelByClass(CLASS_TYPE_SHADOWSMITH,oPC)
					+GetLevelByClass(CLASS_TYPE_SHADOWBANE_INQUISITOR,oPC)
					+GetLevelByClass(CLASS_TYPE_SHADOWBANE_STALKER,oPC)
					+GetLevelByClass(CLASS_TYPE_UMBRAL_DISCIPLE,oPC)
					+GetLevelByClass(CLASS_TYPE_SHADOWLORD,oPC)
					+GetLevelByClass(CLASS_TYPE_SHADOWCASTER,oPC)
					+GetLevelByClass(CLASS_TYPE_CHILD_OF_NIGHT,oPC)
					+GetLevelByClass(CLASS_TYPE_MASTER_OF_SHADOW,oPC)
					+GetLevelByClass(CLASS_TYPE_NOCTUMANCER,oPC)
					+GetLevelByClass(CLASS_TYPE_SHADOWBLADE,oPC)
					+GetLevelByClass(CLASS_TYPE_SHADOWMIND,oPC)
					+GetLevelByClass(CLASS_TYPE_CRINTI_SHADOW_MARAUDER,oPC);


 if (nDone==TRUE)
  return;

 if (!GetIsPC(oPC))
  return;

 SetLocalInt(oMod,"HENCHROGUE",nHistoryA); //Kelem=1, Chelys=2
 SetLocalInt(oMod,"KHACHSPY",nHistoryB); //was spy=1
 SetLocalInt(oMod,"ZARINFLUENCE",nZaralign);
 oZarA=CreateObject(OBJECT_TYPE_CREATURE,"zarala001",lZarA);
 AdjustAlignment(oZarA,ALIGNMENT_GOOD,nZaralign);
 SetLocalInt(oMod,"HENCHCASTDEAD",nHenchDead); //Talu=1, Snajagh=2

 oGear=GetFirstItemInInventory(oPC);
 string sDesc="Bugles can be used to sound pre-arranged signals, allowing for a crude degree of tactical direction amidst the noise and chaos of battle. This instrument can be used to direct henchmen, familiars, summons, etc., in battle. Target a hostile creature to have them attack it, a point on the ground to have them move to it, or a locked/trapped object to have them deal with it to the best of their abilities. To cancel these orders and revert to the standard AI use standard commands such as Attack or Follow.";
 int nPCSlot;
 object oEquip;

 for (nPCSlot=0; nPCSlot < NUM_INVENTORY_SLOTS; nPCSlot++)
  {
   oEquip = GetItemInSlot(nPCSlot,oPC);

   if (GetStringLeft(GetTag(oEquip),5) == "udrow")
    {
     DestroyObject(oEquip);
     SendMessageToPC(oPC,"A Drow item has disintegrated upon being brought to the surface.");
    }
  }

 while (GetIsObjectValid(oGear))
  {
   if (GetTag(oGear)=="henchbugle001")
    {
     IPRemoveAllItemProperties(oGear,DURATION_TYPE_PERMANENT);
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyCastSpell(513,IP_CONST_CASTSPELL_NUMUSES_UNLIMITED_USE),oGear);
     //Long Range Activation, no standard IP_CONST_ for this: #513 from iprp_spells.2da
     SetDescription(oGear,sDesc);
    }

   else if (GetStringLeft(GetTag(oGear),5) == "udrow")
    {
     DestroyObject(oGear);
     SendMessageToPC(oPC,"A Drow item has disintegrated upon being brought to the surface.");
    }

   else if (GetTag(oGear)=="umap001" || GetTag(oGear)=="umap002" || GetTag(oGear)=="umap003"
            || GetTag(oGear)=="plotsymbol001" || GetTag(oGear)== "plotsymbol002"
            || GetTag(oGear)=="beholdband001" || GetTag(oGear)=="beholdband002" || GetTag(oGear)=="beholdband003"
            || GetTag(oGear)=="mask001")
    {
     DestroyObject(oGear);
    }

   oGear=GetNextItemInInventory(oPC);
  }

 if (nZarstore==4)
  {
   oZarB=RetrieveCampaignObject("SwordflightDB","HENCHZAR",lZarB,OBJECT_INVALID,oPC);
   FireHenchman(oPC,oZarB);
   AssignCommand(oZarB,SetIsDestroyable(TRUE));
   DestroyGear(oZarA);
   DelayCommand(1.0,TransferGear(oZarB,oZarA));
   DestroyObject(oZarB,33.0);
  }

 if (!GetIsObjectValid(oBugle))
  {
   CreateItemOnObject("henchbugle001",oZarA);
  }

 if (!GetIsObjectValid(oBook))
  {
   if (GetHasFeat(FEAT_HARDINESS_VERSUS_ENCHANTMENTS,oPC))
    CreateItemOnObject("candlebook001",oPC);

   else if (GetHasFeat(FEAT_QUICK_TO_MASTER,oPC))
    CreateItemOnObject("candlebook002",oPC);

   else if (GetHasFeat(FEAT_STONECUNNING,oPC))
    CreateItemOnObject("candlebook004",oPC);

   else if (GetHasFeat(FEAT_BATTLE_TRAINING_VERSUS_REPTILIANS,oPC))
    CreateItemOnObject("candlebook005",oPC);

   else if (GetHasFeat(FEAT_GOOD_AIM,oPC))
    CreateItemOnObject("candlebook006",oPC);

   else
    CreateItemOnObject("candlebook003",oPC);
  }

 if (nShadow > 0)
  {
   if (!GetIsObjectValid(oOrb))
    CreateItemOnObject("sathrasorb001",oPC);

   DelayCommand(1.5,AddJournalQuestEntry("j_sathrasorb",1,oPC));
  }

 SetTurnerToken(oPC);
 SetHealerToken(oPC);
 SetNatureToken(oPC);
 SetClassToken(oPC);
 SetOddClass(oPC);
 SetCustomToken(66110,sAname);
 SetCustomToken(66111,sFname);

 if (GetGender(oPC)==GENDER_FEMALE)
    {
     SetCustomToken(66112,"fair lady");

     if (nRace==RACIAL_TYPE_ELF)
      {
       SetCustomToken(66115,RandomName(NAME_FIRST_ELF_FEMALE));
       SetCustomToken(66116,RandomName(NAME_LAST_ELF));
      }

     else if (nRace==RACIAL_TYPE_DWARF)
      {
       SetCustomToken(66115,RandomName(NAME_FIRST_DWARF_FEMALE));
       SetCustomToken(66116,RandomName(NAME_LAST_DWARF));
      }

     else if (nRace==RACIAL_TYPE_GNOME)
      {
       SetCustomToken(66115,RandomName(NAME_FIRST_GNOME_FEMALE));
       SetCustomToken(66116,RandomName(NAME_LAST_GNOME));
      }

     else if (nRace==RACIAL_TYPE_HALFLING)
      {
       SetCustomToken(66115,RandomName(NAME_FIRST_HALFLING_FEMALE));
       SetCustomToken(66116,RandomName(NAME_LAST_HALFLING));
      }

     else if (nRace==RACIAL_TYPE_HALFORC)
      {
       SetCustomToken(66115,RandomName(NAME_FIRST_HALFORC_FEMALE));
       SetCustomToken(66116,RandomName(NAME_LAST_HALFORC));
      }

     else if (nRace==RACIAL_TYPE_HALFELF)
      {
       SetCustomToken(66115,RandomName(NAME_FIRST_HALFELF_FEMALE));
       SetCustomToken(66116,RandomName(NAME_LAST_HALFELF));
      }

     else
      {
       SetCustomToken(66115,RandomName(NAME_FIRST_HUMAN_FEMALE));
       SetCustomToken(66116,RandomName(NAME_LAST_HUMAN));
      }
    }

   else
    {
     SetCustomToken(66112,"good sir");

     if (nRace==RACIAL_TYPE_ELF)
      {
       SetCustomToken(66115,RandomName(NAME_FIRST_ELF_MALE));
       SetCustomToken(66116,RandomName(NAME_LAST_ELF));
      }

     else if (nRace==RACIAL_TYPE_DWARF)
      {
       SetCustomToken(66115,RandomName(NAME_FIRST_DWARF_MALE));
       SetCustomToken(66116,RandomName(NAME_LAST_DWARF));
      }

     else if (nRace==RACIAL_TYPE_GNOME)
      {
       SetCustomToken(66115,RandomName(NAME_FIRST_GNOME_MALE));
       SetCustomToken(66116,RandomName(NAME_LAST_GNOME));
      }

     else if (nRace==RACIAL_TYPE_HALFLING)
      {
       SetCustomToken(66115,RandomName(NAME_FIRST_HALFLING_MALE));
       SetCustomToken(66116,RandomName(NAME_LAST_HALFLING));
      }

     else if (nRace==RACIAL_TYPE_HALFORC)
      {
       SetCustomToken(66115,RandomName(NAME_FIRST_HALFORC_MALE));
       SetCustomToken(66116,RandomName(NAME_LAST_HALFORC));
      }

     else if (nRace==RACIAL_TYPE_HALFELF)
      {
       SetCustomToken(66115,RandomName(NAME_FIRST_HALFELF_MALE));
       SetCustomToken(66116,RandomName(NAME_LAST_HALFELF));
      }

     else
      {
       SetCustomToken(66115,RandomName(NAME_FIRST_HUMAN_MALE));
       SetCustomToken(66116,RandomName(NAME_LAST_HUMAN));
      }
    }

 SetCustomToken(66117,RandomName(NAME_FIRST_HUMAN_FEMALE));
 SetCustomToken(66118,RandomName(NAME_LAST_HUMAN));

 if (nRace==RACIAL_TYPE_ELF) //Token 121=Drow name for PC's race
    {
     SetCustomToken(66121,"darthiir");
    }

   else if (nRace == RACIAL_TYPE_DWARF)
    {
     SetCustomToken(66121,"hargluk");
    }

   else if (nRace == RACIAL_TYPE_HALFLING)
    {
     SetCustomToken(66121,"sakphul");
    }

   else if (nRace==RACIAL_TYPE_GNOME)
    {
     SetCustomToken(66121,"yingil");
    }

   else if (nRace==RACIAL_TYPE_HALFELF)
    {
     SetCustomToken(66121,"tu'rilthiir");
    }

   else if (nRace==RACIAL_TYPE_HALFORC)
    {
     SetCustomToken(66121,"cretok");
    }

   else
    {
     SetCustomToken(66121,"rivvil");
    }

 AddJournalQuestEntry("j_recapA",1,oPC);
 AddJournalQuestEntry("j_recapB",1,oPC);
 SetLocalFloat(oMod,"MAINQUEST",1.1);
 SetLocalInt(oMod,"STARTGOLD",nGold);
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
