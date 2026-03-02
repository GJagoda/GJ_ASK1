using System.Collections.Generic;
namespace SchoolRegister.Model.DataModels;
public class Subject {
    public int Id { get; set; }
    public string Name { get; set; } = null!;
    public virtual ICollection<Grade>? Grades { get; set; }
    public virtual ICollection<Teacher>? Teachers { get; set; }
}
