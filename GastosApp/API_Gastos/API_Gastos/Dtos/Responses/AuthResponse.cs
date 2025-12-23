namespace API_Gastos.Dtos.Responses
{
    public class UserInfoDto
    {
        public int Id { get; set; }
        public string Username { get; set; } = string.Empty;
        public string FullName { get; set; } = string.Empty;
    }

    public class LoginResponseDto
    {
        public UserInfoDto User { get; set; } = null!;
        public string Token { get; set; } = string.Empty;
    }
}
