#include "s_library001"
#include "x0_i0_henchman"
#include "prc_inc_racial"

void TransferGear(object oTransB, object oTransA)
{
 object oItem;
 int nSlot;

 //remove equipped items and transfer
 for (nSlot=0; nSlot < NUM_INVENTORY_SLOTS; nSlot++)
  {
   oItem = GetItemInSlot(nSlot,oTransB);

   if (GetIsObjectValid(oItem) && GetTag(oItem) != "zararm001" && GetTag(oItem) !="zarcloak001" && GetTag(oItem) !="zarbelt001"
       && GetTag(oItem) != "zarlute001" && GetTag(oItem) != "zefsword002" && GetTag(oItem) != "airgenhide001")
    {
     CopyItem(oItem,oTransA);
     DestroyObject(oItem);
    }
  }

 //transfer remaining inventory
 oItem = GetFirstItemInInventory(oTransB);

 while (GetIsObjectValid(oItem))
  {
   if (GetIsObjectValid(oItem) && GetTag(oItem) != "zararm001" && GetTag(oItem) !="zarcloak001" && GetTag(oItem) !="zarbelt001"
       && GetTag(oItem) != "zarlute001" && GetTag(oItem) != "zefsword002" && GetTag(oItem) != "airgenhide001")
    {
     CopyItem(oItem,oTransA);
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
       && GetTag(oItem) != "zarlute001" && GetTag(oItem) != "zefsword002" && GetTag(oItem) != "airgenhide001")
    {
     DestroyObject(oItem);
    }
  }

 //destroy remaining inventory
 oItem = GetFirstItemInInventory(oTrans);

 while (GetIsObjectValid(oItem))
  {
   if (GetIsObjectValid(oItem) && GetTag(oItem) != "zararm001" && GetTag(oItem) !="zarcloak001" && GetTag(oItem) !="zarbelt001"
       && GetTag(oItem) != "zarlute001" && GetTag(oItem) != "zefsword002" && GetTag(oItem) != "airgenhide001")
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
 location lZarA=GetLocation(GetObjectByTag("wp_zarpt001"));
 location lZarB=GetLocation(GetObjectByTag("wp_zarpt002"));
 string sAname=GetAnimalCompanionName(oPC);
 string sFname=GetFamiliarName(oPC);
 object oZarA;
 object oZarB;
 object oRest=GetItemPossessedBy(oPC,"vigrune001");
 int nRace=MyPRCGetRacialType(oPC);
 int nGold=GetGold(oPC);

 if (nDone==TRUE)
  return;

 if (!GetIsPC(oPC))
  return;


 SetLocalInt(oMod,"ZARINFLUENCE",nZaralign);
 oZarA=CreateObject(OBJECT_TYPE_CREATURE,"zarala001",lZarA);
 AdjustAlignment(oZarA,ALIGNMENT_GOOD,nZaralign);

 if (nZarstore==2)
  {
   oZarB=RetrieveCampaignObject("SwordflightDB","HENCHZAR",lZarB,OBJECT_INVALID,oPC);
   FireHenchman(oPC,oZarB);
   AssignCommand(oZarB,SetIsDestroyable(TRUE));
   DestroyGear(oZarA);
   DelayCommand(1.0,TransferGear(oZarB,oZarA));
   DestroyObject(oZarB,33.0);
  }

 if (!GetIsObjectValid(oRest))
  {
   CreateItemOnObject("vigrune001",GetObjectByTag("pl_mmbarrel001"));
   CreateItemOnObject("vigrune001",GetObjectByTag("pl_mmchest001"));
   CreateItemOnObject("vigrune001",GetObjectByTag("pl_ytchest001"));
   //CreateItemOnObject("vigrune001",GetObjectByTag("pl_ytbarrel001"));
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
 AddJournalQuestEntry("j_recap",1,oPC);
 AddJournalQuestEntry("j_pirate",1,oPC);
 SetLocalInt(GetModule(),"STARTGOLD",nGold);
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
