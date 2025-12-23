using API_Gastos.Data.Context;
using API_Gastos.Data.Models;
using API_Gastos.Dtos.Requests;
using API_Gastos.Dtos.Responses;
using API_Gastos.Interface;
using API_Gastos.Utils;
using Microsoft.EntityFrameworkCore;

namespace API_Gastos.Services
{
    public class ExpenseService(DbContextApp dbContext) : IService
    {
        public async Task<ResultApi<List<ExpenseResponseGet>>> GetExpensesByUser(int idUser, DateTime date, CancellationToken cancellationToken)
        {
            try
            {
                if (date == default) date = DateTime.Today;
                var expenses = await dbContext.Expenses.Where(x => x.IdUser == idUser && x.CreatedAt.Month == date.Month)
                   .Include(e => e.Category)
                   .Select(e => new
                        ExpenseResponseGet(
                        e.Id,
                        e.Title,
                        e.Balance,
                        e.CreatedAt,
                        e.Category
                   ))
                .AsNoTracking()
                .ToListAsync(cancellationToken);
                return ResultApi<List<ExpenseResponseGet>>.Complete(expenses, $"Gasto del mes {date.Month}");
            }
            catch (Exception ex)
            {
                return ResultApi<List<ExpenseResponseGet>>.Failure($"No se han podidos filtrar los datos: ${ex.Message}");
            }
        }

        public async Task<ResultApi<ExpenseResponse>> CreateExpense(int idUser, ExpenseDto request, CancellationToken cancellationToken = default)
        {
            try
            {
                var newExpense = await dbContext.Expenses.AddAsync(new Expense
                {
                    IdUser = idUser,
                    Title = request.Title,
                    Balance = request.Balance,
                    IdCategory = request.IdCategory
                });
                await dbContext.SaveChangesAsync(cancellationToken);
                return ResultApi<ExpenseResponse>.Complete(new ExpenseResponse(
                    newExpense.Entity.Id,
                    request.Title,
                    request.Balance,
                    newExpense.Entity.IdCategory
                ));
            }
            catch (Exception ex)
            {
                return ResultApi<ExpenseResponse>.Failure($"Error al crear: {ex.Message}");
            }
        }

        public async Task<ResultApi<ExpenseResponse>> UpdateExpense(int id, ExpenseDto request, CancellationToken cancellationToken = default)
        {
            try
            {
                var expense = await dbContext.Expenses.FirstOrDefaultAsync(x => x.Id == id, cancellationToken);
                if (expense == null) return ResultApi<ExpenseResponse>.Failure("No se ha encontrado el gasto.");
                if (Update(expense, request)) await dbContext.SaveChangesAsync(cancellationToken);
                return ResultApi<ExpenseResponse>.Complete(new ExpenseResponse(expense.Id, expense.Title, expense.Balance, expense.IdCategory));
            }
            catch (Exception ex)
            {
                return ResultApi<ExpenseResponse>.Failure($"Error al actualizar: {ex.Message}");
            }
        }

        public async Task<ResultApi> DeleteExpense(int id, CancellationToken cancellationToken = default)
        {
            try
            {
                var expense = await dbContext.Expenses.FirstOrDefaultAsync(x => x.Id == id, cancellationToken);
                if (expense == null) return ResultApi.Failure("No se ha encontrado el gasto.");
                dbContext.Remove(expense);
                await dbContext.SaveChangesAsync(cancellationToken);
                return ResultApi<string?>.Complete(null, $"El gasto {expense.Title} se ha eliminado.");
            }
            catch (Exception ex)
            {
                return ResultApi.Failure($"Error al eliminar: {ex.Message}");
            }
        }

        private bool Update(Expense expense, ExpenseDto dto)
        {
            bool updated = false;

            if (expense.IdCategory != dto.IdCategory)
            {
                expense.IdCategory = dto.IdCategory;
                updated = true;
            }

            if (expense.Balance != dto.Balance)
            {
                expense.Balance = dto.Balance;
                updated = true;
            }

            if (expense.Title != dto.Title)
            {
                expense.Title = dto.Title;
                updated = true;
            }

            return updated;

        }
    }
}
