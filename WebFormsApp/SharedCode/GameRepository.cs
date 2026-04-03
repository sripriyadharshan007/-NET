using System;
using System.Collections.Generic;
using System.Linq;
using System.Data.SqlClient;
using System.Configuration;

namespace WebFormsApp
{
    public class DetailedGameModel
    {
        public int Id { get; set; }
        public string Title { get; set; }
        public string Genre { get; set; }
        public decimal Price { get; set; }
        public double Rating { get; set; }
        public string ImageUrl { get; set; }
        public string Description { get; set; }
    }

    public class GameReview
    {
        public int Id { get; set; }
        public int GameId { get; set; }
        public string Username { get; set; }
        public int Rating { get; set; }
        public string CommentText { get; set; }
        public DateTime CreatedAt { get; set; }
    }

    public static class GameDataStore
    {
        private static string connString = ConfigurationManager.ConnectionStrings["GameStoreDB"].ConnectionString;

        private static List<DetailedGameModel> enrichedMetadata = new List<DetailedGameModel>
        {
            new DetailedGameModel { Title = "Grand Theft Auto VI", Description = "The next evolution in open-world gaming. Return to Vice City and experience the most immersive and detailed criminal underworld ever created." },
            new DetailedGameModel { Title = "Elden Chronicles", Description = "Rise, Ye Tarnished, and journey through the Lands Between in this award-winning action RPG masterpiece by FromSoftware." },
            new DetailedGameModel { Title = "Cyber Nexus 2077", Description = "A sprawling open-world RPG set in a neon-drenched future where cybernetic enhancements are the norm and corporate greed rules the streets." },
            new DetailedGameModel { Title = "Galactic Odyssey", Description = "Explore the furthest reaches of the galaxy, discover alien civilizations, and save your home world from an ancient cosmic threat." },
            new DetailedGameModel { Title = "Apex Legends", Description = "Conquer with character in Apex Legends, a free-to-play Hero shooter where legendary characters with powerful abilities team up to battle for fame & fortune." },
            new DetailedGameModel { Title = "Valorant", Description = "A 5v5 character-based tactical shooter where precise gunplay meets unique agent abilities. Stay sharp and outplay the competition." },
            new DetailedGameModel { Title = "HADES II", Description = "The first-ever sequel from Supergiant Games builds on the best aspects of the original god-like rogue-like dungeon crawler in an all-new, action-packed, endlessly replayable experience." },
            new DetailedGameModel { Title = "Stardew Valley", Description = "Escape to the countryside and start your new life in this open-ended country-life RPG! Restore the town to its former glory and build the farm of your dreams." },
            new DetailedGameModel { Title = "Civilization VII", Description = "The legendary strategy game franchise returns. Build an empire to stand the test of time through diplomacy, warfare, and scientific discovery." },
            new DetailedGameModel { Title = "Red Dead Redemption 2", Description = "Winner of over 175 Game of the Year Awards and recipient of over 250 perfect scores, Red Dead Redemption 2 is an epic tale of honor and loyalty at the dawn of the modern age." },
            new DetailedGameModel { Title = "God of War Ragnarok", Description = "Kratos and Atreus must journey to each of the Nine Realms in search of answers as Asgardian forces prepare for a prophesied battle that will end the world." },
            new DetailedGameModel { Title = "Baldur's Gate 3", Description = "Gather your party and return to the Forgotten Realms in a tale of fellowship and betrayal, sacrifice and survival, and the lure of absolute power." }
        };

        private static List<DetailedGameModel> GetFallbackGames()
        {
            return new List<DetailedGameModel>
            {
                new DetailedGameModel { Id = 1, Title = "Grand Theft Auto V", Genre = "Open World", Price = 29.99M, Rating = 4.8, ImageUrl = "/images/games/grand_theft_auto_v.jpg", Description = "A sprawling open-world crime drama." },
                new DetailedGameModel { Id = 2, Title = "Cyberpunk 2077", Genre = "Sci-Fi", Price = 59.99M, Rating = 4.5, ImageUrl = "/images/games/cyberpunk_2077.jpg", Description = "A neon-soaked RPG set in a futuristic dystopia." },
                new DetailedGameModel { Id = 3, Title = "Spider-Man 2", Genre = "Action", Price = 69.99M, Rating = 4.9, ImageUrl = "/images/games/spider_man_2.jpg", Description = "Web-swing through New York as Peter Parker and Miles Morales." },
                new DetailedGameModel { Id = 4, Title = "Red Dead Redemption 2", Genre = "Open World", Price = 59.99M, Rating = 4.9, ImageUrl = "/images/games/red_dead_redemption_2.jpg", Description = "An epic tale of life in America's unforgiving heartland." },
                new DetailedGameModel { Id = 5, Title = "Apex Legends", Genre = "Free to Play", Price = 0.00M, Rating = 4.6, ImageUrl = "/images/games/apex_legends.jpg", Description = "Conquer with character in this free-to-play Hero shooter." },
                new DetailedGameModel { Id = 6, Title = "Valorant", Genre = "Free to Play", Price = 0.00M, Rating = 4.3, ImageUrl = "/images/games/valorant.jpg", Description = "A 5v5 character-based tactical shooter." },
                new DetailedGameModel { Id = 7, Title = "HADES II", Genre = "Action", Price = 29.99M, Rating = 4.9, ImageUrl = "/images/games/hades_ii.jpg", Description = "God-like rogue-like dungeon crawler." },
                new DetailedGameModel { Id = 8, Title = "Stardew Valley", Genre = "RPG", Price = 14.99M, Rating = 4.8, ImageUrl = "/images/games/stardew_valley.jpg", Description = "Escape to the countryside and start your new life." },
                new DetailedGameModel { Id = 9, Title = "Civilization VII", Genre = "Strategy", Price = 59.99M, Rating = 4.4, ImageUrl = "/images/games/civilization_vii.jpg", Description = "Build an empire to stand the test of time." },
                new DetailedGameModel { Id = 10, Title = "Counter-Strike 2", Genre = "Free to Play", Price = 0.00M, Rating = 4.2, ImageUrl = "/images/games/counter_strike_2.jpg", Description = "The next chapter in the world's premier tactical shooter." },
                new DetailedGameModel { Id = 11, Title = "Hollow Knight", Genre = "Action", Price = 14.99M, Rating = 4.9, ImageUrl = "/images/games/hollow_knight.jpg", Description = "Forge your own path in Hollow Knight!" },
                new DetailedGameModel { Id = 12, Title = "Baldur's Gate 3", Genre = "RPG", Price = 59.99M, Rating = 4.9, ImageUrl = "/images/games/baldurs_gate_3.jpg", Description = "Gather your party and return to the Forgotten Realms." },
                new DetailedGameModel { Id = 13, Title = "Forza Horizon 5", Genre = "Racing", Price = 59.99M, Rating = 4.7, ImageUrl = "/images/games/forza_horizon_5.jpg", Description = "Your ultimate Horizon Adventure awaits!" }
            };
        }

        public static List<DetailedGameModel> GetAllGames()
        {
            List<DetailedGameModel> games = new List<DetailedGameModel>();
            try 
            {
                using (SqlConnection conn = new SqlConnection(connString))
                {
                    string sql = "SELECT Id, Title, Genre, Price, Rating, ImageUrl FROM Games";
                    SqlCommand cmd = new SqlCommand(sql, conn);
                    conn.Open();
                    SqlDataReader rdr = cmd.ExecuteReader();
                    while (rdr.Read())
                    {
                        games.Add(new DetailedGameModel
                        {
                            Id = Convert.ToInt32(rdr["Id"]),
                            Title = rdr["Title"].ToString(),
                            Genre = rdr["Genre"].ToString(),
                            Price = Convert.ToDecimal(rdr["Price"]),
                            Rating = Convert.ToDouble(rdr["Rating"]),
                            ImageUrl = rdr["ImageUrl"] != DBNull.Value ? rdr["ImageUrl"].ToString() : ""
                        });
                    }
                }
            }
            catch 
            {
                return GetFallbackGames();
            }

            if (games.Count == 0) return GetFallbackGames();
            return games;
        }

        public static DetailedGameModel GetGameById(int id)
        {
            DetailedGameModel game = null;
            try 
            {
                using (SqlConnection conn = new SqlConnection(connString))
                {
                    string sql = "SELECT Id, Title, Genre, Price, Rating, ImageUrl FROM Games WHERE Id = @Id";
                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.Parameters.AddWithValue("@Id", id);
                    conn.Open();
                    SqlDataReader rdr = cmd.ExecuteReader();
                    if (rdr.Read())
                    {
                        game = new DetailedGameModel
                        {
                            Id = Convert.ToInt32(rdr["Id"]),
                            Title = rdr["Title"].ToString(),
                            Genre = rdr["Genre"].ToString(),
                            Price = Convert.ToDecimal(rdr["Price"]),
                            Rating = Convert.ToDouble(rdr["Rating"]),
                            ImageUrl = rdr["ImageUrl"] != DBNull.Value ? rdr["ImageUrl"].ToString() : ""
                        };
                    }
                }
            }
            catch { }

            if (game != null)
            {
                // Assign enriched metadata if available (Description)
                // We use Title for mapping to ensure it survived ID shifts
                var meta = enrichedMetadata.FirstOrDefault(m => game.Title.ToLower().Contains(m.Title.ToLower()) || m.Title.ToLower().Contains(game.Title.ToLower()));
                if (meta != null)
                {
                    game.Description = meta.Description;
                }
                else 
                {
                    game.Description = "A thrilling adventure awaits in this title. Experience unique gameplay mechanics and immersive storytelling in a vast, unexplored world.";
                }
                return game;
            }

            return null;
        }

        public static List<GameReview> GetReviewsForGame(int gameId)
        {
            List<GameReview> reviews = new List<GameReview>();
            try 
            {
                using (SqlConnection conn = new SqlConnection(connString))
                {
                    string sql = "SELECT * FROM GameReviews WHERE GameId = @Id ORDER BY CreatedAt DESC";
                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.Parameters.AddWithValue("@Id", gameId);
                    conn.Open();
                    SqlDataReader rdr = cmd.ExecuteReader();
                    while (rdr.Read())
                    {
                        reviews.Add(new GameReview
                        {
                            Id = Convert.ToInt32(rdr["Id"]),
                            GameId = Convert.ToInt32(rdr["GameId"]),
                            Username = rdr["Username"].ToString(),
                            Rating = Convert.ToInt32(rdr["Rating"]),
                            CommentText = rdr["CommentText"].ToString(),
                            CreatedAt = Convert.ToDateTime(rdr["CreatedAt"])
                        });
                    }
                }
            }
            catch { }
            return reviews;
        }

        public static void AddReview(int gameId, string username, int rating, string commentText)
        {
            try 
            {
                using (SqlConnection conn = new SqlConnection(connString))
                {
                    string sql = "INSERT INTO GameReviews (GameId, Username, Rating, CommentText, CreatedAt) VALUES (@GameId, @Username, @Rating, @Comment, GETDATE())";
                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.Parameters.AddWithValue("@GameId", gameId);
                    cmd.Parameters.AddWithValue("@Username", username);
                    cmd.Parameters.AddWithValue("@Rating", rating);
                    cmd.Parameters.AddWithValue("@Comment", commentText);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                }
            }
            catch { }
        }
    }
}
