using Microsoft.EntityFrameworkCore;
using WebProductsStore.DBContexts;

var builder = WebApplication.CreateBuilder(args);

// Add services to the container.
builder.Services.AddControllersWithViews();

var configuration = builder.Configuration;
var connectionString = builder.Configuration.GetConnectionString("DefaultConnection").Replace("{USERNAME}", "admin").Replace("{PASSWORD}", "admin");
builder.Services.AddDbContext<ProductDBContext>(options => options.UseNpgsql(connectionString));

var app = builder.Build();

// Configure the HTTP request pipeline.
if (!app.Environment.IsDevelopment())
{
    app.UseExceptionHandler("/Home/Error");
}
app.UseStaticFiles();

app.UseRouting();

app.UseAuthorization();

app.MapControllerRoute(
    name: "default",
    pattern: "{controller=Products}/{action=Index}/{id?}");

app.Run();
