void main()
{
 AdjustAlignment(GetPCSpeaker(),ALIGNMENT_GOOD,1);

 object oItem = GetItemPossessedBy(GetPCSpeaker(), "elixheal001");
 if(GetIsObjectValid(oItem) != 0)
   DestroyObject(oItem);
}
