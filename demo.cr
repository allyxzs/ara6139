# Command-line demo for ARA 6139 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara6139"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara6139.summary(lang)
puts Ara6139::FUNC[lang]
puts Ara6139.privacy_note(lang)
puts
puts "== Ideas =="
Ara6139::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara6139.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Leisure notes =="
Ara6139.leisure_notes(lang).each { |note| puts "* #{note}" }
puts
puts "Budget per day (700 over 7 days): #{Ara6139.budget_per_day(700.0, 7)}"
puts "Water for 3h at 31C: #{Ara6139.water_liters(3.0, 31.0)}L"
puts "Trail 9km at 3km/h: #{Ara6139.trail_time_hours(9.0, 3.0)}h"
puts "Sunscreen reapplications in 5h: #{Ara6139.sunscreen_reapplications(5.0)}"
puts "Collection 18/24: #{Ara6139.collection_progress(18, 24)}%"
tasks = [Ara6139::Task.new("bookings", true), Ara6139::Task.new("pack")]
records = [Ara6139::Record.new("beach kit", 1, true), Ara6139::Record.new("documents", 1)]
moments = [Ara6139::Moment.new("09:00", "start"), Ara6139::Moment.new("17:30", "sunset")]
puts "Tasks: #{Ara6139.tasks_done(tasks)}/#{tasks.size}"
puts "Records checked: #{Ara6139.checked_count(records)}/#{records.size}"
puts Ara6139.retrospective(moments, lang)
