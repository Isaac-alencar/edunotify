categories = [
  { name: "Announcements", slug: "announcements" },
  { name: "Academic Calendar Updates", slug: "academic-calendar" },
  { name: "Class Cancellations", slug: "class-cancellations" },
  { name: "Exam Notices", slug: "exam-notices" },
  { name: "Results & Grades", slug: "results-grades" },
  { name: "Events & Activities", slug: "events-activities" },
  { name: "Clubs & Societies", slug: "clubs-societies" },
  { name: "Lost & Found", slug: "lost-and-found" },
  { name: "Fee & Payment Info", slug: "fee-payment" },
  { name: "Library Notices", slug: "library-notices" },
  { name: "Internship & Job Postings", slug: "career-opportunities" },
  { name: "Health & Safety Alerts", slug: "health-safety" },
  { name: "IT & Technical Support", slug: "it-support" },
  { name: "Housing & Campus Facilities", slug: "housing-facilities" },
  { name: "Student Council", slug: "student-council" }
]

categories.each do |category|
  Category.find_or_create_by!(slug: category[:slug]) do |c|
    c.name = category[:name]
  end
end
