using System.Reflection;
using System.Runtime.CompilerServices;
using System.Runtime.Loader;
using System.Xml.Linq;

if (args.Length != 2)
{
    Console.Error.WriteLine("Expected the game Managed directory and the staged mod directory.");
    return 2;
}

string managedPath = Path.GetFullPath(args[0]);
AssemblyLoadContext.Default.Resolving += (context, name) =>
{
    string candidate = Path.Combine(managedPath, name.Name + ".dll");
    return File.Exists(candidate) ? context.LoadFromAssemblyPath(candidate) : null;
};

return Verify(managedPath, Path.GetFullPath(args[1]));

// Register assembly resolution before the JIT sees any game types.
[MethodImpl(MethodImplOptions.NoInlining)]
static int Verify(string managedPath, string package)
{
    XElement manifest = XDocument.Load(Path.Combine(package, "manifest.xml")).Root
        ?? throw new InvalidDataException("Missing manifest root.");
    string version = ModHelper.GetGameVersion();
    if (!manifest.Element("GameVersions")!.Elements("Version").Any(entry => entry.Value == version))
    {
        Console.Error.WriteLine($"Installed game {version} does not match the manifest baseline.");
        return 1;
    }

    string[] assemblyPaths = manifest.Element("Assemblies")!.Elements("Assembly")
        .Select(entry => Path.Combine(package, entry.Value))
        .ToArray();
    // Outside Unity, the scanner has no loader-populated game assembly list.
    // Supply only actual managed assemblies from the reference installation.
    var gameAssemblies = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
    foreach (string file in System.IO.Directory.EnumerateFiles(managedPath, "*.dll", SearchOption.AllDirectories))
    {
        try
        {
            gameAssemblies.Add(AssemblyName.GetAssemblyName(file).Name!);
        }
        catch (BadImageFormatException)
        {
            // Native libraries are not managed assembly references.
        }
    }

    if (assemblyPaths.Any(path => gameAssemblies.Contains(AssemblyName.GetAssemblyName(path).Name!)))
    {
        Console.Error.WriteLine("The mod package contains a game assembly.");
        return 1;
    }

    ModScanResult result = ModScanner.Scan(assemblyPaths, gameAssemblies, folderPath: package, localFolder: true);
    if (result.Refused || result.Capabilities.Count != 0 || result.Pending.Count != 0 || result.MethodsScanned == 0)
    {
        Console.Error.WriteLine("The offline game scanner did not approve the package.");
        Console.Error.WriteLine(result.Error ?? result.FormatFindings());
        return 1;
    }

    Type[] entryPoints = assemblyPaths
        .SelectMany(path => AssemblyLoadContext.Default.LoadFromAssemblyPath(path).GetExportedTypes())
        .Where(type => type.IsClass && !type.IsAbstract && typeof(IMod).IsAssignableFrom(type))
        .ToArray();
    if (entryPoints.Length != 1 || entryPoints[0].GetConstructor(Type.EmptyTypes) is null)
    {
        Console.Error.WriteLine("Expected one public, constructible IMod entry point.");
        return 1;
    }

    Console.WriteLine($"Offline game {version} scanner passed ({result.MethodsScanned} methods, zero capabilities or hard flags).");
    Console.WriteLine("Native IMod entry point verified without invoking it.");
    return 0;
}
