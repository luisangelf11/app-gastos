using System.Security.Claims;

namespace API_Gastos.Extensions
{
    public static class ClaimsPrincipalExtensions
    {
        public static int GetUserId(this ClaimsPrincipal principal)
        {
            var userId = principal.FindFirstValue(ClaimTypes.NameIdentifier);
            if (string.IsNullOrEmpty(userId))
                throw new InvalidOperationException("El claim NameIdentifier no se encontró en el claim principal.");
            if (int.TryParse(userId, out int id))
                return id;
            throw new InvalidOperationException($"El claim NameIdentifier ({userId}) no es un entero válido.");
        }
    }
}
