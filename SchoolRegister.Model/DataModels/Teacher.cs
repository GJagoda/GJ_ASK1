using System.Collections.Generic;
namespace SchoolRegister.Model.DataModels;
public class Teacher : User {
    public virtual ICollection<Subject>? Subjects { get; set; }
}
