void main()
{
 object oPC=GetPCSpeaker();
 object oZat=GetItemPossessedBy(OBJECT_SELF,"zatbook001");
 GiveXPToCreature(GetPCSpeaker(),30);
 AssignCommand(OBJECT_SELF,ActionGiveItem(oZat,oPC));
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
