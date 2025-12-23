using API_Gastos.Services;
using API_Gastos.Utils;
using Microsoft.AspNetCore.Mvc;

namespace API_Gastos.Controllers
{
    [ApiController]
    [Route("category")]
    public class CategoryController(CategoryService categoryService): BaseController
    {

        [HttpGet("[action]")]
        public async Task<IActionResult> GetAll(CancellationToken cancellationToken = default)
        {
            var categories = await categoryService.GetCategories(cancellationToken);
            return MapResult(categories);
        }
    }
}
