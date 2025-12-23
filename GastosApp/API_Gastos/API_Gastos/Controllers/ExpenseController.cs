using API_Gastos.Dtos.Requests;
using API_Gastos.Extensions;
using API_Gastos.Services;
using API_Gastos.Utils;
using Microsoft.AspNetCore.Authentication.JwtBearer;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace API_Gastos.Controllers
{
    [ApiController]
    [Route("expense")]
    [Authorize(AuthenticationSchemes = JwtBearerDefaults.AuthenticationScheme)]
    public class ExpenseController(ExpenseService expenseService) : BaseController
    {
        [HttpGet("[action]")]
        public async Task<IActionResult> GetAllByDate([FromQuery] DateTime date = default, CancellationToken cancellationToken = default)
        {
            var expenses = await expenseService.GetExpensesByUser(User.GetUserId(), date, cancellationToken);
            return MapResult(expenses);
        }

        [HttpPost("[action]")]
        public async Task<IActionResult> CreateExpense([FromBody] ExpenseDto request, CancellationToken cancellationToken = default)
        {
            var expense = await expenseService.CreateExpense(User.GetUserId() ,request, cancellationToken);
            return MapResult(expense);
        }

        [HttpPut("[action]/{Id}")]
        public async Task<IActionResult> UpdateExpense(int id, [FromBody] ExpenseDto request, CancellationToken cancellationToken = default)
        {
            var expense = await expenseService.UpdateExpense(id, request, cancellationToken);
            return MapResult(expense);
        }

        [HttpDelete("[action]/{Id}")]
        public async Task<IActionResult> DeleteExpense(int id, CancellationToken cancellationToken = default)
        {
            var expense = await expenseService.DeleteExpense(id, cancellationToken);
            return MapResult(expense);
        }
    }
}
