void main()
{
 object oPC=GetPCSpeaker();
 string sID=GetStringRight(GetTag(OBJECT_SELF),3);
 int nXP=GetJournalQuestExperience("j_dghost");

 CreateItemOnObject("dwarfbone001",oPC,1,"dwarfbone"+sID);
 GiveXPToCreature(oPC,nXP/16);
 DestroyObject(OBJECT_SELF,0.5);
}
