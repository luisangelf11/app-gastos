using API_Gastos.Data.Context;
using API_Gastos.Data.Models;
using Microsoft.EntityFrameworkCore;

namespace API_Gastos.Data.Seaders
{
    public static class DbInitializer
    {
        public static void Seed(DbContextApp context)
        {
            context.Database.Migrate();

            if (!context.Categories.Any())
            {
                var categories = new List<Category> {
                    new Category {name = "Compras"},
                    new Category {name = "Hogar"},
                    new Category {name = "Entretenimiento"},
                    new Category {name = "Deportes"},
                    new Category {name = "Salud"},
                    new Category {name = "Educacion"},
                    new Category {name = "Otros"},
                };
                context.Categories.AddRange(categories);
                context.SaveChanges();
            }
        }
    }
}
