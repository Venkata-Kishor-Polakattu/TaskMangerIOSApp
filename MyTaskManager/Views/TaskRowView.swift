import SwiftUI

struct TaskRowView: View {
    @Bindable var task: TaskItem
    
    var body: some View {
        HStack(spacing: 12){ //remove spacing N check
            Button{
                task.isCompleted.toggle()
            }label: {
                Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                    .font(.title2)
                    .accessibilityLabel(task.isCompleted ? "Mark incomplete ": "Mark complete")
            }
            .buttonStyle(.plain)//try changing style
            VStack(alignment: .leading, spacing: 4){
                Text(task.title)
                    .font(.headline)
                    .strikethrough(task.isCompleted)
                
                HStack{
                    Text(task.priority.rawValue)
                    if let dueDate = task.dueDate{
                        Text(dueDate, style: .date)
                    }
                }
                .font(.caption)
                .foregroundStyle(.secondary)
            }
            Spacer()
        }
        .padding(.vertical, 4)
    }
}
