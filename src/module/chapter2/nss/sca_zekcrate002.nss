void main()
{
 object oPC=GetPCSpeaker();
 int nQuest=GetLocalInt(GetModule(),"MAINQUEST");
 int nRnd=Random(6)+1;

 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 GiveXPToCreature(oPC,5);
 CreateItemOnObject("nw_it_msmlmisc14",oPC); //Gargoyle Skull
 CreateItemOnObject("nw_it_msmlmisc19",oPC); //Fairy Dust
 CreateItemOnObject("nw_it_msmlmisc13",oPC); //Skeleton's Knuckle
 CreateItemOnObject("x1_wmgrenade007",oPC,d2());  //Thunderstone

 switch(nRnd)
  {
   case 1:
   CreateItemOnObject("nw_it_msmlmisc08",oPC); //Fire Beetle Belly
   break;

   case 2:
   CreateItemOnObject("nw_it_msmlmisc25",oPC); //Ichor
   break;

   case 3:
   CreateItemOnObject("nw_it_msmlmisc12",oPC); //Fenberry
   break;

   case 4:
   CreateItemOnObject("nw_it_msmlmisc07",oPC); //Ettercap Gland
   break;

   case 5:
   CreateItemOnObject("nw_it_msmlmisc08",oPC); //Fire Beetle Belly
   CreateItemOnObject("nw_it_msmlmisc07",oPC); //Ettercap Gland
   break;

   case 6:
   CreateItemOnObject("nw_it_msmlmisc25",oPC); //Ichor
   CreateItemOnObject("nw_it_msmlmisc12",oPC); //Fenberry
   break;
  }

 if (nQuest < 4)
  {
   AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
   FloatingTextStringOnCreature("You have stolen something.",oPC);
  }
}
