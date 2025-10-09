void main()
{
 object oPC=GetPCSpeaker();

 GiveXPToCreature(oPC,60);
 CreateItemOnObject("quartzblue001",oPC);
 CreateItemOnObject("quartzblue001",oPC);

 if (d2()==2)
  CreateItemOnObject("quartzblue001",oPC);

 if (GetLocalInt(OBJECT_SELF,"ONCEDONE")==TRUE && GetLocalInt(OBJECT_SELF,"ONCEDONE2")==TRUE)
  SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
