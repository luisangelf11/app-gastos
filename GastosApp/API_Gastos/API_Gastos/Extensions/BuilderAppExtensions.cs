using API_Gastos.Interface;
using Microsoft.AspNetCore.Authentication.JwtBearer;
using Microsoft.IdentityModel.Tokens;
using System.Text;

namespace API_Gastos.Extensions
{
    public static class BuilderAppExtensions
    {
        public static void RegisterServices(this WebApplicationBuilder builder)
        {
            var servicestype = typeof(IService);
            var assembly = servicestype.Assembly;
            var services = assembly.GetTypes().Where(t => t.IsClass && !t.IsAbstract && servicestype.IsAssignableFrom(t));
            foreach (var s in services)
                builder.Services.AddScoped(s);
        }
        public static void RegisterAuthenticationScheme(this WebApplicationBuilder builder)
        {
            builder.Services.AddAuthentication(JwtBearerDefaults.AuthenticationScheme).AddJwtBearer(options =>
            {
                var key = builder.Configuration["Jwt:Key"];
                options.TokenValidationParameters = new TokenValidationParameters
                {
                    ValidateIssuer = true,
                    ValidateAudience = false,
                    ValidateIssuerSigningKey = true,
                    ValidIssuer = builder.Configuration["Jwt:Issuer"],
                    IssuerSigningKey = new SymmetricSecurityKey(Encoding.ASCII.GetBytes(key!))
                };
            });
        }
    }
}
