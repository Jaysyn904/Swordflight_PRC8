// check the state of the NPC to see if level-drained.

int StartingConditional()
{
    effect eState = GetFirstEffect(OBJECT_SELF);
    while (GetIsEffectValid(eState))
    {
        if (GetEffectType(eState) == EFFECT_TYPE_NEGATIVELEVEL)
        {
            return TRUE;
        }
        eState = GetNextEffect(OBJECT_SELF);
    }
    return FALSE;
}
