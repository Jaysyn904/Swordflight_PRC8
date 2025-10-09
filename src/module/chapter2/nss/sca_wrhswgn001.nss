//Rewards PC's successful pickpocket check with a random item of small value,
//a small XP reward, and an alignment shift.

void main()
{
 object oPC=GetPCSpeaker();
 int nRnd=Random(14);
 string sItem;
 int nXP=32+d8();

  switch (nRnd)
   {
    case 0:
     sItem="nw_it_mpotion011"; //Lesser Restoration Potion
    break;

    case 1:
     sItem="nw_it_medkit001"; //Healer's Kit +1
    break;

    case 2:
     sItem="nw_it_mpotion001"; //Cure Light Wounds Potion
    break;

   case 3:
    sItem="nw_it_mpotion020"; //Cure Moderate Wounds Potion
   break;

   case 4:
    sItem="nw_it_mpotion009"; //Bless Potion
   break;

   case 5:
    sItem="nw_it_mneck023"; //Glittering Necklace
   break;

   case 6:
    sItem="nw_it_mneck024"; //Amulet of Will
   break;

   case 7:
    sItem="nw_it_mring024"; //Ring of Fortitude
   break;

   case 8:
    sItem="nw_it_mboots010"; //Boots of Reflexes
   break;

   case 9:
    sItem="gauntcombat001"; //Gauntlets of Combat Skill
   break;

   case 10:
    sItem="magicgloves001"; //Gloves of Magic Handling
   break;

   case 11:
    sItem="spellgloves001"; //Gloves of Spellcasting
   break;

   case 12:
    sItem="nw_maarcl055"; //Cloak of Protection
   break;

   case 13:
    sItem="nw_it_mneck006"; //Scarab of Protection
   break;
  }

 CreateItemOnObject(sItem,oPC,1);
 GiveXPToCreature(oPC,nXP);
 AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
 SendMessageToPC(oPC,"You have stolen something.");
}
