void main()
{
 object oPC=GetPCSpeaker();
 string sID=GetStringRight(GetTag(OBJECT_SELF),3);
 object oPort=GetObjectByTag("wp_xerxport"+sID);
 location lPort=GetLocation(oPort);
 int nXP=GetJournalQuestExperience("j_codea");

 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_portxerx"+sID,lPort,TRUE);
 GiveXPToCreature(oPC,nXP/2);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
 SetMapPinEnabled(oPort,1);

 if (sID=="002")
  {
   AddJournalQuestEntry("j_codea",2,oPC);
  }
}
