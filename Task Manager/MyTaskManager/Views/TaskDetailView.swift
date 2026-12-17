import SwiftUI

struct TaskDetailView: View {
    @Bindable var task: TaskItem
    
    var body: some View {
        Form{
            Section("Task"){
                TextField("Title", text: $task.title)
                TextField("Notes", text: $task.notes, axis: .vertical)
                    .lineLimit(3...6)
            }
            
            Section("Status"){
                Toggle("Completed", isOn: $task.isCompleted)
                Picker("Priority", selection: $task.priority){
                    ForEach(TaskPriority.allCases){priority in
                        
                        Text(priority.rawValue).tag(priority)
                    }
                }
                
                if let dueDate = task.dueDate{
                    LabeledContent("Due date"){
                        Text(dueDate, style: .date)
                    }
                }else{
                    Text("No due date").foregroundStyle(.secondary)
                }
            }
        }
        .navigationTitle("Task Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}
