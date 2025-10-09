//Boots of the Shifting Sands: X1_IT_MBOOTS001
void main()
{
 object oItem=CreateItemOnObject("x1_it_mboots001",GetPCSpeaker(),1);
 SetIdentified(oItem,TRUE);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
