void main()
{
 object oPC=GetFirstPC();
 object oFoeA=GetObjectByTag("ahunterx001");
 object oFoeB=GetObjectByTag("ahunterx002");
 object oFoeC=GetObjectByTag("ahunterx003");
 object oFoeD=GetObjectByTag("ahunterx004");
 object oFoeE=GetObjectByTag("ahunterx005");

 SendMessageToPC(oPC,"You resolved the situation peacefully.");
 GiveXPToCreature(oPC,200);
 CreateItemOnObject("pdkamulet001",oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 SetPlotFlag(oFoeA,TRUE);
 SetPlotFlag(oFoeB,TRUE);
 SetPlotFlag(oFoeC,TRUE);
 SetPlotFlag(oFoeD,TRUE);
 SetPlotFlag(oFoeE,TRUE);
}
