using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebFormsApp
{
    public partial class Home : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindGamesData();
                BindRecommendations();
            }
        }

        private void BindGamesData()
        {
            var allGames = GameDataStore.GetAllGames();

            // Purchase Hiding Logic: If user is logged in, filter out owned games
            if (Session["UserId"] != null)
            {
                string userId = Session["UserId"] as string;
                var library = Session["UserLibrary"] as List<LibraryItem> ?? new List<LibraryItem>();
                var ownedIds = library.Where(l => l.UserId == userId).Select(l => l.GameId).ToList();
                allGames = allGames.Where(g => !ownedIds.Contains(g.Id)).ToList();
            }
            
            // Featured Games 
            rptFeaturedGames.DataSource = allGames.Take(4).ToList();
            rptFeaturedGames.DataBind();

            // Trending Games 
            rptTrendingGames.DataSource = allGames.Skip(4).Take(4).ToList();
            rptTrendingGames.DataBind();
        }

        private void BindRecommendations()
        {
            var allGames = GameDataStore.GetAllGames();
            string userId = Session["UserId"] as string;

            // Purchase Hiding Logic: If user is logged in, filter out owned games
            if (!string.IsNullOrEmpty(userId))
            {
                var library = Session["UserLibrary"] as List<LibraryItem> ?? new List<LibraryItem>();
                var ownedIds = library.Where(l => l.UserId == userId).Select(l => l.GameId).ToList();
                allGames = allGames.Where(g => !ownedIds.Contains(g.Id)).ToList();
            }
            
            // Unauthenticated state: Standard grids only.
            if (string.IsNullOrEmpty(userId))
                return; 

            // Track user footprints to form AI rule-based decisions
            var userLibrary = Session["UserLibrary"] as List<LibraryItem>;
            var userViewHistory = Session["UserViewedIds"] as List<int>; 
            
            List<string> userGenres = new List<string>();
            List<int> excludedGameIds = new List<int>();

            // Phase 1: Read Purchases
            if (userLibrary != null && userLibrary.Any(l => l.UserId == userId))
            {
                foreach(var libItem in userLibrary.Where(l => l.UserId == userId))
                {
                    excludedGameIds.Add(libItem.GameId); // Don't recommend what they already bought
                    
                    var fullGame = allGames.FirstOrDefault(g => g.Id == libItem.GameId);
                    if (fullGame != null)
                        userGenres.Add(fullGame.Genre);
                }
            }

            // Phase 2: Read Tracking Log History
            if (userViewHistory != null && userViewHistory.Count > 0)
            {
                foreach(int viewedId in userViewHistory)
                {
                    var fullGame = allGames.FirstOrDefault(g => g.Id == viewedId);
                    if (fullGame != null)
                        userGenres.Add(fullGame.Genre);
                }
            }

            // Phase 3: Rule Logic Algorithms
            if (userGenres.Count == 0) return; // User has absolute 0 history metadata

            // Resolve the Most Frequently browsed/played Genre
            var favoriteGenre = userGenres.GroupBy(g => g)
                                           .OrderByDescending(g => g.Count())
                                           .Select(g => g.Key)
                                           .FirstOrDefault();

            // Sift for top-rated software remaining in that exact category
            var recommendations = allGames.Where(g => g.Genre == favoriteGenre && !excludedGameIds.Contains(g.Id))
                                               .OrderByDescending(g => g.Rating)
                                               .Take(4)
                                               .ToList();

            // AI Fallback Mode: If user owns everything in that genre, recommend globally unpurchased top-rated games
            if (recommendations.Count == 0)
            {
                recommendations = allGames.Where(g => !excludedGameIds.Contains(g.Id))
                                               .OrderByDescending(g => g.Rating)
                                               .Take(4).ToList();
            }

            // UI Toggle & Injection
            if (recommendations.Count > 0)
            {
                rptRecommendedGames.DataSource = recommendations;
                rptRecommendedGames.DataBind();
                pnlRecommended.Visible = true;
            }
        }

        protected void rptGames_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "ViewDetails")
            {
                int gameId = Convert.ToInt32(e.CommandArgument);
                
                // Track Viewed Activity into Session memory for the Recommendation Algorithm loop!
                var viewHistory = Session["UserViewedIds"] as List<int> ?? new List<int>();
                if (!viewHistory.Contains(gameId))
                {
                    viewHistory.Add(gameId);
                    // Commit tracking metric
                    Session["UserViewedIds"] = viewHistory;
                }

                // Standard redirect wrapper simulation
                // Response.Redirect($"GameDetails.aspx?id={gameId}");
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Tracking recorded successfully! Navigate back home to see AI algorithms update live based on your engagement parameters.');", true);
            }
        }
    }
}
