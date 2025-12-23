using API_Gastos.Data.Models;
using Microsoft.EntityFrameworkCore;

namespace API_Gastos.Data.Context
{
    public class DbContextApp(DbContextOptions<DbContextApp> options) : DbContext(options)
    {
        public DbSet<User> Users { get; set; }
        public DbSet<Expense> Expenses { get; set; }
        public DbSet<Category> Categories { get; set; }
    }
}
