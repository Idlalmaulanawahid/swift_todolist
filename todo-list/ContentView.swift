//swift
import SwiftUI

struct TodoItem: Identifiable {
    let id = UUID()
    var title: String
    var isDone: Bool = false
}

struct TodoListView: View {
    @State private var tasks: [TodoItem] = []
    @State private var newTask: String = ""

    var body: some View {
        NavigationView {
            VStack {
                HStack {
                    TextField("Add new task", text: $newTask)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                    Button(action: {
                        guard !newTask.isEmpty else { return }
                        tasks.append(TodoItem(title: newTask))
                        newTask = ""
                    }) {
                        Image(systemName: "plus.circle.fill")
                            .font(.title)
                            .foregroundColor(.blue)
                    }
                }
                .padding()

                List {
                    ForEach(tasks) { task in
                        HStack {
                            Image(systemName: task.isDone ? "checkmark.circle.fill" : "circle")
                                .foregroundColor(task.isDone ? .green : .gray)
                                .onTapGesture {
                                    if let index = tasks.firstIndex(where: { $0.id == task.id }) {
                                        tasks[index].isDone.toggle()
                                    }
                                }
                            Text(task.title)
                                .strikethrough(task.isDone)
                        }
                    }
                    .onDelete { indexSet in
                        tasks.remove(atOffsets: indexSet)
                    }
                }
            }
            .navigationTitle("To-Do List")
        }
    }
}

#Preview {
    TodoListView()
}
