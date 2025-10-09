//Rewards PC's successful search check with a random item of small value
//and a small XP reward.

void main()
{
 object oPC=GetPCSpeaker();
 int nRnd=Random(11);
 string sItem;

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
    sItem="nw_it_mglove008"; //Gloves of Discipline
   break;

   case 10:
    sItem="nw_it_mglove004"; //Gloves of Concentration
   break;
  }

 CreateItemOnObject(sItem,oPC,1);
 GiveXPToCreature(oPC,20);

}
