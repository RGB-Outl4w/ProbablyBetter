namespace ProbablyBetter
{
    public sealed class ModEntry : IMod
    {
        private string modId = null!;
        private ModLog log = null!;

        public void Init(ModManifest manifest)
        {
            modId = manifest.ID;
            log = new ModLog(manifest);
        }

        public void OnEnable()
        {
            ModHook.OnModAssetsLoaded += OnAssetsLoaded;
        }

        public void OnDisable()
        {
            ModHook.OnModAssetsLoaded -= OnAssetsLoaded;
        }

        private void OnAssetsLoaded(LoadedMod mod)
        {
            if (mod.Manifest.ID == modId)
            {
                log.Log(ModHelper.GetLocalized(modId, "foundation_loaded"));
            }
        }
    }
}
