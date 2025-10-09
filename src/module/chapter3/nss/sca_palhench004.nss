void main()
{
 object oSelf=OBJECT_SELF;
 object oTarget=GetLocalObject(oSelf,"Henchman_Spell_Target");

 ActionUseFeat(FEAT_REMOVE_DISEASE,oTarget);
}
