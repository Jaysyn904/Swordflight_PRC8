void main()
{
 object oSelf=OBJECT_SELF;
 object oPC=GetPCSpeaker();
 object oDagger=GetItemPossessedBy(oSelf,"vardagger001");

 ActionGiveItem(oDagger,oPC);
 AssignCommand(oPC,TakeGoldFromCreature(1000,oSelf));
 //GiveGoldToCreature(oPC,1000);
 SetLocalInt(oSelf,"PCTALK",1);
 SetPlotFlag(oSelf,TRUE);
}
