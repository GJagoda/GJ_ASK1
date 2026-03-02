using System.Collections.Generic;
namespace SchoolRegister.Model.DataModels;
public class SchoolClass {
    public int Id { get; set; }
    public string Name { get; set; } = null!;
    public virtual ICollection<Student>? Students { get; set; }
}
