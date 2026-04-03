using System;
using System.Linq;
using System.Web.UI;

namespace WebFormsApp
{
    public partial class _Default : Page
    {
        public DetailedGameModel DiscountPromoGame { get; set; }
        public DetailedGameModel SubPromo1 { get; set; }
        public DetailedGameModel SubPromo2 { get; set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            var allGames = GameDataStore.GetAllGames();
            
            // Purchase Hiding Logic: If user is logged in, filter out owned games from lists
            if (Session["UserId"] != null)
            {
                string currentUserId = Session["UserId"].ToString();
                var library = Session["UserLibrary"] as System.Collections.Generic.List<LibraryItem> ?? new System.Collections.Generic.List<LibraryItem>();
                var ownedGameIds = library.Where(l => l.UserId == currentUserId).Select(l => l.GameId).ToList();
                allGames = allGames.Where(g => !ownedGameIds.Contains(g.Id)).ToList();
            }
            
            DiscountPromoGame = allGames.FirstOrDefault(g => g.Title.Contains("Starfield") || g.Title.Contains("Cyber")) ?? allGames.ElementAtOrDefault(1);
            SubPromo1 = allGames.FirstOrDefault(g => g.Title.Contains("Stardew Valley")) ?? allGames.ElementAtOrDefault(2);
            SubPromo2 = allGames.FirstOrDefault(g => g.Title.Contains("HADES II") || g.Title.Contains("Overwatch")) ?? allGames.ElementAtOrDefault(3);

            // Fallbacks
            if (DiscountPromoGame == null) DiscountPromoGame = new DetailedGameModel { Title = "ARC Raiders Proxy", Price = 19.73M, ImageUrl = "" };
            if (SubPromo1 == null) SubPromo1 = new DetailedGameModel { Title = "Startup Company", Price = 2.44M, ImageUrl = "" };
            if (SubPromo2 == null) SubPromo2 = new DetailedGameModel { Title = "Wall World", Price = 0.51M, ImageUrl = "" };
        }

        protected string GetImage(DetailedGameModel game)
        {
            return GameImageHelper.GetImageUrl(game.Title, game.ImageUrl);
        }
    }
}
