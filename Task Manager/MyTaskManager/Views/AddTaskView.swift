import Foundation
import SwiftData
import SwiftUI

struct AddTaskView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    
    @State private var title = ""
    @State private var notes = ""
    @State private var priority: TaskPriority = .medium
    @State private var includeDueDate = false
    @State private var dueDate = Date.now
    @State private var errorMessage : String?
    
    var body: some View {
        NavigationStack{
            Form{
                Section("Task"){
                    TextField("Title", text: $title)
                    TextField("Notes", text: $notes, axis: .vertical)
                        .lineLimit(3...6) // change limit and check later
                }
                Section("Details"){
                    Picker("Priority", selection: $priority){
                        ForEach(TaskPriority.allCases){priority in
                            Text(priority.rawValue).tag(priority) // remove the tag later and see what happens -> this tag just showing the priority value
                        }
                    }
                    Toggle("Set due date", isOn: $includeDueDate)
                    if includeDueDate {
                        DatePicker("Due date", selection: $dueDate, displayedComponents: .date)
                    }
                }
                
                if let errorMessage {
                    Section {
                        Text(errorMessage).foregroundStyle(.red)
                    }
                }
            }
            .navigationTitle("New Task") // initially this creates left-aligned, large header
            .navigationBarTitleDisplayMode(.inline)// this forces navigation title to stay small and centered inside the top bar [.large(Default) -> big, bold title is displayed .inline -> keeps and title impact and centered directly inside the top navigation bar at all times
            
            .toolbar{ // toolbar tell SwiftUI that we wanna add interactive items (like buttons) to the navigation bar at the top or bottom of your view
                ToolbarItem(placement: .topBarTrailing){
                    Button("Cancel") {dismiss()}
                }
                ToolbarItem(placement: .topBarLeading){
                    Button("Save"){saveTask()}
                        .disabled(title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
        }
    }
    
    private func saveTask(){
        let cleanTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !cleanTitle.isEmpty else {
            errorMessage = "Please enter a task title."
            return
        }
        
        let task = TaskItem(title: cleanTitle,
                            notes: notes,
                            dueDate: includeDueDate ? dueDate : nil,
                            priority: priority)
        modelContext.insert(task)
        dismiss()
    }
}
