using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace API_Gastos.Data.Models
{
    [Table("Expense")]
    public class Expense
    {
        [Key]
        public int Id { get; set; }
        public string Title { get; set; } = string.Empty;
        public decimal Balance { get; set; }
        public int IdUser { get; set;  }
        public int IdCategory { get; set; }
        public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

        [ForeignKey(nameof(IdCategory))]
        public virtual Category Category { get; set; } = null!;

        [ForeignKey(nameof(IdUser))]
        public virtual User User { get; set; } = null!;
    }
}
