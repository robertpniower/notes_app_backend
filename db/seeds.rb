# 1. Clean up existing data
puts "Cleaning database..."
# Delete in order of dependency to avoid foreign key errors
NoteVersion.delete_all
Note.delete_all
Project.delete_all
Category.delete_all

# 2. Create a default Category
category = Category.create!(
  name: "General",
  description: "Main category for all notes and projects"
)

# 3. Define some "Long Content" for the versions
def long_note_content(index)
  <<~TEXT
    ## Note Reflection ##{index}
    This is a detailed record of the project progress.

    ### Key Takeaways:
    * Research phase is complete.
    * Integration with Lexxy editor is proceeding as planned.
    * Database schema version 2026_02_24_112850 is stable.

    Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur.

    Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.

    ---
    *Auto-generated log entry for testing rich text rendering.*
  TEXT
end

# 4. Create 10 Projects
puts "Creating 10 projects with 10 notes each..."

10.times do |p_idx|
  project = Project.create!(
    title: "Project #{p_idx + 1}: Alpha Initiative",
    description: "A high-level project aimed at testing the new Lexxy rich text integration.",
    category: category
  )

  # 5. Create 10 Notes for each Project
  10.times do |n_idx|
    note = Note.create!(
      title: "Daily Standup - Day #{n_idx + 1}",
      project: project,
      category: category
    )

    # 6. Create the long version content
    NoteVersion.create!(
      note: note,
      content: long_note_content(n_idx + 1)
    )
  end
end

puts "Success! Created #{Project.count} projects, #{Note.count} notes, and #{NoteVersion.count} versions."
