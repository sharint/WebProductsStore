using System.Reflection.Metadata;
using Microsoft.EntityFrameworkCore;
using WebProductsStore.Models;

namespace WebProductsStore.DBContexts
{
    public class ProductDBContext : DbContext
    {
        public DbSet<Product> products { get; set; } = null!;
        public ProductDBContext(DbContextOptions<ProductDBContext> options) : base(options)
        {
            Database.EnsureCreated();
        }
        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            modelBuilder.HasDefaultSchema("public");
            modelBuilder.UseIdentityAlwaysColumns();
            modelBuilder.UseSerialColumns();
            modelBuilder.Entity<Product>()
            .Property(p => p.Id)
        .   ValueGeneratedOnAdd();
            base.OnModelCreating(modelBuilder);
        }
    }
}
