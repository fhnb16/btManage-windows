using System.Globalization;

namespace BtManage;

/// <summary>
/// Names of the headphone settings the core reports: its keys and option words are looked up
/// among the strings (MakerKey_…, MakerOption_…); a band of an equalizer is named by its
/// frequency or its place; anything else is shown as the core spelled it.
/// </summary>
internal static class MakerText
{
    /// <summary>The name of a setting.</summary>
    public static string Key(string key)
    {
        if (Lookup("MakerKey_" + key) is { } known)
        {
            return known;
        }

        if (key.StartsWith("eq_hz_", StringComparison.Ordinal) && int.TryParse(key.AsSpan(6), out var hz))
        {
            return hz < 1000
                ? Strings.Format("MakerBand_hz", hz)
                : Strings.Format("MakerBand_khz", (hz / 1000.0).ToString("0.#", CultureInfo.CurrentCulture));
        }

        if (key.StartsWith("eq_band_", StringComparison.Ordinal) && int.TryParse(key.AsSpan(8), out var place))
        {
            return Strings.Format("MakerBand_place", place);
        }

        return Spelled(key);
    }

    /// <summary>The name of one option of a choice.</summary>
    public static string Option(string word)
    {
        if (Lookup("MakerOption_" + word) is { } option)
        {
            return option;
        }

        if (Lookup("MakerKey_" + word) is { } key)
        {
            return key;
        }

        if (word.Length > 0 && word.All(char.IsAsciiDigit))
        {
            return word;
        }

        var split = word.LastIndexOf('_');
        if (split > 0 && int.TryParse(word.AsSpan(split + 1), NumberStyles.None, CultureInfo.InvariantCulture, out var number))
        {
            var stem = word[..split];
            switch (stem)
            {
                case "minutes":
                case "db":
                case "user":
                case "preset":
                    return Strings.Format("MakerOption_" + stem, number);
                case "percent":
                    return Strings.Format("PercentFormat", number);
            }

            if (Lookup("MakerOption_" + stem) is { } named)
            {
                return $"{named} {number}";
            }
        }

        return Spelled(word);
    }

    /// <summary>The maker as it prints its name.</summary>
    public static string Brand(string brand) => brand switch
    {
        "apple" => "Apple",
        "beats" => "Beats",
        "sony" => "Sony",
        "samsung" => "Samsung",
        "nothing" => "Nothing",
        "soundcore" => "Soundcore",
        "google" => "Google",
        "huawei" => "Huawei",
        "oneplus" => "OnePlus",
        "bose" => "Bose",
        "jbl" => "JBL",
        "jabra" => "Jabra",
        "earfun" => "EarFun",
        "1more" => "1MORE",
        "soundpeats" => "SOUNDPEATS",
        "sennheiser" => "Sennheiser",
        "dell" => "Dell",
        "fairphone" => "Fairphone",
        "cambridge" => "Cambridge Audio",
        "moondrop" => "Moondrop",
        "baseus" => "Baseus",
        "qcy" => "QCY",
        "skullcandy" => "Skullcandy",
        _ => Spelled(brand),
    };

    /// <summary>A word with no translation: with spaces and a capital.</summary>
    private static string Spelled(string word)
    {
        var text = word.Replace('_', ' ');
        return text.Length == 0 ? text : char.ToUpperInvariant(text[0]) + text[1..];
    }

    /// <summary>A string, or null when there is none by that name.</summary>
    private static string? Lookup(string name)
    {
        try
        {
            var text = Strings.Get(name);
            return string.IsNullOrEmpty(text) ? null : text;
        }
        catch (Exception)
        {
            // The resource loader may throw on a name it does not have.
            return null;
        }
    }
}
