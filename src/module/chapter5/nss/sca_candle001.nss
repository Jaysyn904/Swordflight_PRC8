void main()
{
 object oPC=GetPCSpeaker();
 object oBook=GetItemPossessedBy(oPC,"candlebook001");
 string sRef=GetResRef(oBook);

 if (sRef=="candlebook001")
  SetCustomToken(204,"the Magical Treatise of Seriem Galuren");

 if (sRef=="candlebook002")
  SetCustomToken(204,"the Historical Memoirs of Sandar Kadathin");

 if (sRef=="candlebook003")
  SetCustomToken(204,"the Chronicles of Warlord Gurgumuk");

 if (sRef=="candlebook004")
  SetCustomToken(204,"Barun Tharuk's Chronicle of the Kings of Shanatar");

 if (sRef=="candlebook005")
  SetCustomToken(204,"Zeko Tazoc's Technical Journal");

 if (sRef=="candlebook006")
  SetCustomToken(204,"the Green Book of Eastmarch");
}
