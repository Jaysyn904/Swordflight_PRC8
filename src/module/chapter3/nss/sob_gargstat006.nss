void main()
{
 object oArea=GetArea(OBJECT_SELF);
 int nDone=GetLocalInt(oArea,"GARGSPWN");
 object oItem=GetInventoryDisturbItem();
 string sTag=GetTag(oItem);
 int nDist=GetInventoryDisturbType();

 if (nDone==FALSE && nDist==INVENTORY_DISTURB_TYPE_REMOVED && sTag=="keylich003")
 {
  SignalEvent(OBJECT_SELF,EventUserDefined(150));
  SpeakString("Gargoyles leap at you as you remove the key!");
  SetLocalInt(oArea,"GARGSPWN",TRUE);
 }
}
