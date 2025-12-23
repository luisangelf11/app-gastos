using API_Gastos.Data.Context;
using API_Gastos.Data.Models;
using API_Gastos.Interface;
using API_Gastos.Utils;
using Microsoft.AspNetCore.Http.HttpResults;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace API_Gastos.Services
{
    public class CategoryService(DbContextApp dbContext): IService
    {
        public async Task<ResultApi<List<Category>>> GetCategories(CancellationToken cancellationToken)
        {
            try
            {
                var categories = await dbContext.Categories.ToListAsync(cancellationToken);
                return ResultApi<List<Category>>.Complete(categories);
            }
            catch (Exception ex)
            {
                return ResultApi<List<Category>>.Failure(ex.Message);
            }
        }
    }
}
