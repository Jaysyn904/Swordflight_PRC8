//Rewards PC's successful search check with a random item of small value
//and a small XP reward.

void main()
{
 object oPC=GetPCSpeaker();
 int nRnd=Random(19);
 string sItem;
 int nXP=20+d4(5);

  switch (nRnd)
   {
    case 0:
     sItem="nw_it_mpotion011"; //Lesser Restoration Potion
    break;

    case 1:
     sItem="nw_it_medkit002"; //Healer's Kit +3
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
    sItem="gauntcombat002"; //Greater Gauntlets of Combat Skill
   break;

   case 10:
    sItem="magicgloves002"; //Greater Gloves of Magic Handling
   break;

   case 11:
    sItem="spellgloves002"; //Greater Gloves of Spellcasting
   break;

   case 12:
    sItem="nw_maarcl055"; //Cloak of Protection
   break;

   case 13:
    sItem="nw_it_mneck006"; //Scarab of Protection
   break;

   case 14:
    sItem="nw_it_mpotion002"; //Cure Serious Wounds Potion
   break;

   case 15:
    sItem="nw_it_mboots001"; //Boots of Striding +1
   break;

   case 16:
    sItem="nw_maarcl031"; //Nymph Cloak +1
   break;

   case 17:
    sItem="nw_it_trap013"; //Minor Blob of Acid Trap
   break;

   case 18:
    sItem="nw_it_medkit001"; //Healer's Kit +1
   break;
  }

 CreateItemOnObject(sItem,oPC,1);
 GiveXPToCreature(oPC,nXP);
}
