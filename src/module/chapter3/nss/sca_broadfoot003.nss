void main()
{
 object oPC=GetPCSpeaker();
 object oBrena=GetObjectByTag("broadfoot002");

 CreateItemOnObject("curesevpot001",oBrena,10);
 CreateItemOnObject("brfootsword002",oBrena);
 CreateItemOnObject("brfootsword003",oBrena);
 CreateItemOnObject("toughamulet101",oBrena);
 CreateItemOnObject("royalwillring101",oBrena);
 CreateItemOnObject("toughbelt101",oBrena);
 CreateItemOnObject("brfootcloak001",oBrena);

 SendMessageToPC(oPC,"You have recovered Brena's equipment.");
 GiveXPToCreature(oPC,25);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
