void main()
{
 object oPC=GetPCSpeaker();
 object oWiz=GetObjectByTag("draxun001");

 GiveXPToCreature(oPC,15);
 SetPlotFlag(oWiz,TRUE);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
