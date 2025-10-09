void main()
{
 object oPC=GetPCSpeaker();
 object oStone=GetItemPossessedBy(oPC,"yellowstone001");
 int nStone=GetItemStackSize(oStone);

 if (GetIsObjectValid(oStone) && nStone > 1)
  {
   SetItemStackSize(oStone,nStone-1);
   SetLocalInt(OBJECT_SELF,"LEFT",3);
  }

 else if (GetIsObjectValid(oStone))
  {
   DestroyObject(oStone);
   SetLocalInt(OBJECT_SELF,"LEFT",3);
  }
}
