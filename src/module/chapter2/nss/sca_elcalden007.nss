void main()
{
 object oItem=CreateItemOnObject("fleetarmor001",GetPCSpeaker(),1);
 SetIdentified(oItem,TRUE);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
