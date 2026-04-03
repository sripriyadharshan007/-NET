using System;
using System.Web;

namespace WebFormsApp
{
    public static class GameImageHelper
    {
        public static string GetImageUrl(string title, object dbImageUrl = null)
        {
            if (string.IsNullOrEmpty(title)) return "/images/games/placeholder.jpg";
            
            string sanitized = title.ToLower()
                .Replace(" ", "_")
                .Replace(":", "")
                .Replace("-", "_")
                .Replace(".", "_")
                .Replace("'", "")
                .Replace("!", "");

            // 1. Check for local premium assets (priority)
            string localJpg = string.Format("/images/games/{0}.jpg", sanitized);
            if (System.IO.File.Exists(HttpContext.Current.Server.MapPath(localJpg))) return localJpg;
            
            string localPng = string.Format("/images/games/{0}.png", sanitized);
            if (System.IO.File.Exists(HttpContext.Current.Server.MapPath(localPng))) return localPng;

            // 2. Handle database provided image URL / ID
            if (dbImageUrl != null && !string.IsNullOrEmpty(dbImageUrl.ToString()))
            {
                string raw = dbImageUrl.ToString().Trim();
                
                // Case A: Full external URL
                if (raw.StartsWith("http", StringComparison.OrdinalIgnoreCase))
                {
                    // If it's already a Steam-related URL, we reconstruct the reliable/fastly version
                    var steamMatch = System.Text.RegularExpressions.Regex.Match(raw, @"(\d{5,7})");
                    if (steamMatch.Success && (raw.Contains("steam") || raw.Contains("jpgpps") || raw.Contains("steamstatic")))
                    {
                        string appId = steamMatch.Groups[1].Value;
                        string steamUrl = string.Format("shared.fastly.steamstatic.com/store_item_assets/steam/apps/{0}/header.jpg", appId);
                        return string.Format("https://images.weserv.nl/?url={0}&w=800", steamUrl);
                    }

                    // For other external URLs, just proxy them to bypass category blocks
                    string cleanUrl = raw.Replace("https://", "").Replace("http://", "");
                    return string.Format("https://images.weserv.nl/?url={0}&w=800", cleanUrl);
                }
                
                // Case B: Local path starting with /
                if (raw.StartsWith("/")) return raw;

                // Case C: Raw Steam ID (if user just pasted "1222630")
                var idOnlyMatch = System.Text.RegularExpressions.Regex.Match(raw, @"^(\d{5,7})$");
                if (idOnlyMatch.Success)
                {
                    string appId = idOnlyMatch.Groups[1].Value;
                    string steamUrl = string.Format("shared.fastly.steamstatic.com/store_item_assets/steam/apps/{0}/header.jpg", appId);
                    return string.Format("https://images.weserv.nl/?url={0}&w=800", steamUrl);
                }
            }

            return "/images/games/placeholder.jpg";
        }
    }
}
