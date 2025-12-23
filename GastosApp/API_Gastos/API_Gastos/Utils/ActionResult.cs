using Microsoft.AspNetCore.Http.HttpResults;
using Microsoft.AspNetCore.Mvc;

namespace API_Gastos.Utils
{
    public abstract class BaseController : ControllerBase
    {
        protected IActionResult MapResult<T>(ResultApi<T> result)
        {
            if (result.Success)
                return Ok(result);
            
            return BadRequest(new
            {
                Data = (object?)null,
                Success = false,
                Messages = result.Messages
            });
        }

        protected IActionResult MapResult(ResultApi result)
        {
            if (result.Success)
                return Ok(result);
            
            return BadRequest(new
            {
                Data = (object?)null,
                Success = false,
                Messages = result.Messages
            });
        }
    }
}
