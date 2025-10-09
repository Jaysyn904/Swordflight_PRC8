//Quartz Crystal: NW_IT_MSMLMISC11
void main()
{
 object oPC=GetPCSpeaker();

 GiveXPToCreature(oPC,60);
 CreateItemOnObject("nw_it_msmlmisc11",oPC);
 CreateItemOnObject("nw_it_msmlmisc11",oPC);

 if (d2()==2)
  CreateItemOnObject("nw_it_msmlmisc11",oPC);

 if (GetLocalInt(OBJECT_SELF,"ONCEDONE")==TRUE && GetLocalInt(OBJECT_SELF,"ONCEDONE2")==TRUE)
  SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
