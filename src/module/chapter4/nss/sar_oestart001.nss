#include "s_library001"
#include "x0_i0_henchman"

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
       && GetTag(oItem) != "zarlute001" && GetTag(oItem) != "zarlute002" && GetTag(oItem) != "zefsword002" && GetTag(oItem) != "airgenhide001")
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
       && GetTag(oItem) != "zarlute001" && GetTag(oItem) != "zarlute002" && GetTag(oItem) != "zefsword002" && GetTag(oItem) != "airgenhide001")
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
       && GetTag(oItem) != "zarlute001" && GetTag(oItem) != "zarlute002" && GetTag(oItem) != "zefsword002" && GetTag(oItem) != "airgenhide001")
    {
     DestroyObject(oItem);
    }
  }

 //destroy remaining inventory
 oItem = GetFirstItemInInventory(oTrans);

 while (GetIsObjectValid(oItem))
  {
   if (GetIsObjectValid(oItem) && GetTag(oItem) != "zararm001" && GetTag(oItem) !="zarcloak001" && GetTag(oItem) !="zarbelt001"
       && GetTag(oItem) != "zarlute001" && GetTag(oItem) != "zarlute002" && GetTag(oItem) != "zefsword002" && GetTag(oItem) != "airgenhide001")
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

 if (nDone==TRUE)
  return;

 if (!GetIsPC(oPC))
  return;


 SetLocalInt(oMod,"ZARINFLUENCE",nZaralign);
 oZarA=CreateObject(OBJECT_TYPE_CREATURE,"zarala001",lZarA);
 AdjustAlignment(oZarA,ALIGNMENT_GOOD,nZaralign);
 SetLocalInt(oMod,"HENCHCASTDEAD",nHenchDead); //Talu=1, Snajagh=2

 if (nZarstore==3)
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
 DelayCommand(3.0,AssignCommand(oPC,SpeakString("Looks like this is a dead end. I should go find Zarala")));
}
