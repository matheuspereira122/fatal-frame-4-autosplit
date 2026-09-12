state("FATAL_FRAME_MOL")
{
    byte chapter : 0x325BAF8;
    int igt      : 0x325BB10;
}

startup
{
    refreshRate = 30;
}

start
{
    return old.igt == 0 && current.igt > 0;
}

reset
{
    return old.igt > 2
        && current.igt == 0
        && current.chapter == 0;
}

split
{
    return current.chapter == old.chapter + 1;
}

gameTime
{
    return TimeSpan.FromSeconds(current.igt);
}

isLoading
{
    return true;
}