using API_Gastos.Data.Context;
using API_Gastos.Data.Models;
using API_Gastos.Dtos.Requests;
using API_Gastos.Dtos.Responses;
using API_Gastos.Extensions;
using API_Gastos.Services;
using API_Gastos.Utils;
using Microsoft.AspNetCore.Authentication.JwtBearer;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace API_Gastos.Controllers
{
    [ApiController]
    [Route("auth")]
    public class AuthController(DbContextApp dbContext, AuthService authService) : ControllerBase
    {
        [HttpPost("register")]
        public async Task<IActionResult> Register([FromBody] AuthRegisterDto request)
        {
            var exist = await dbContext.Users.FirstOrDefaultAsync(x => x.Username == request.Username);
            if (exist is not null) return BadRequest(ResultApi.Failure("Este usuario ya posee una cuenta."));
            await dbContext.AddAsync(new User
            {
                Username = request.Username,
                FullName = request.FullName,
                Password = BCrypt.Net.BCrypt.HashPassword(request.Password)
            });
            await dbContext.SaveChangesAsync();
            return Ok(ResultApi<string?>.Complete(null, "¡El usuario fue creado exitosamente!"));
        }

        [HttpPost("login")]
        public async Task<IActionResult> Login([FromBody] AuthLoginDto request)
        {
            List<string> msj = [""];
            var user = await dbContext.Users.FirstOrDefaultAsync(x => x.Username == request.Username);
            if (user == null || !BCrypt.Net.BCrypt.Verify(request.Password, user.Password))
                return Unauthorized(ResultApi.Failure("Sus credenciales son incorrectas"));
            var token = authService.GenerateToken(user);
            var responseData = new LoginResponseDto
            {
                User = new UserInfoDto
                {
                    Id = user.Id,
                    Username = user.Username,
                    FullName = user.FullName,
                },
                Token = token
            };
            return Ok(ResultApi<LoginResponseDto>.Complete(responseData, "Login exitoso"));
        }

        [HttpGet("profile")]
        [Authorize(AuthenticationSchemes = JwtBearerDefaults.AuthenticationScheme)]
        public async Task<IActionResult> Profile(CancellationToken cancellationToken = default)
        {
            var user = await dbContext.Users.Include(u => u.Expenses)
                .FirstOrDefaultAsync(x => x.Id == User.GetUserId(), cancellationToken);
            if (user == null) return NotFound("Usuario no encontrado");
            return Ok(new
            {
                user.Id,
                user.Username,
                user.FullName,
                Expenses = user.Expenses.Select(e => new { e.Id, e.Title, e.Balance, e.Category.name })
            });
        }
    }
}
