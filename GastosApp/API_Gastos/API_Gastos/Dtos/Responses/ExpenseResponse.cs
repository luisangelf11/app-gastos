using API_Gastos.Data.Models;

namespace API_Gastos.Dtos.Responses
{
    public record ExpenseResponse(int Id, string Title, decimal Balance, int IdCategory);
    public record ExpenseResponseGet(int Id, string Title, decimal Balance, DateTime CreatedAt, Category Category);
}
