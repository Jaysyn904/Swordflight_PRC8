void main()
{
 object oPC=GetPCSpeaker();
 int nRndA=d2();
 int nRndB=Random(5)+1;

 GiveXPToCreature(oPC,1+nRndB);
 CreateItemOnObject("nw_it_mpotion001",oPC,nRndA);
 CreateItemOnObject("nw_it_mpotion020",oPC,nRndA);

 if (nRndB > 3)
  CreateItemOnObject("nw_it_mpotion002",oPC);

 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
