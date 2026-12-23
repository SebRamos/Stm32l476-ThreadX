using InitFunction = void (*)();

extern "C"
{
    extern InitFunction  __init_array_start[];
    extern InitFunction  __init_array_end[];
}

extern "C" void runGlobalConstructors()
{
    for (InitFunction* function = __init_array_start; function != __init_array_end; ++function)
    {
        (*function)();
    }
}
