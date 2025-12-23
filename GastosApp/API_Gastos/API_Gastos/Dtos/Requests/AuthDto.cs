namespace API_Gastos.Dtos.Requests
{
    public record AuthRegisterDto(string FullName, string Username, string Password);

    public record AuthLoginDto(string Username, string Password);
}
