void main()
{
 object oPC=GetPCSpeaker();
 string sItem=GetLocalString(OBJECT_SELF,"MYITEM");
 int nXP=GetLocalInt(OBJECT_SELF,"MYXP");

 object oItem=CreateItemOnObject(sItem,oPC);
 SetIdentified(oItem,TRUE);

 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 GiveXPToCreature(oPC,nXP);
 AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
 FloatingTextStringOnCreature("You have stolen something.",oPC);
}
