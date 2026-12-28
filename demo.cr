# Command-line demo for ARA 5529 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5529"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5529.summary(lang)
puts Ara5529.privacy_note(lang)
puts
puts "== Ideas =="
Ara5529::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5529.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5529.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5529.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5529::Task.new("venue", true), Ara5529::Task.new("cake")]
guests = [Ara5529::Guest.new("Ana", 1, true), Ara5529::Guest.new("Bob", 1)]
moments = [Ara5529::Moment.new("19:00", "arrival"), Ara5529::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5529.tasks_done(tasks)}/#{tasks.size} (#{Ara5529.progress(Ara5529.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5529.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5529.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5529.budget_share(195.5, guests.size)}"
puts Ara5529.retrospective(moments, lang)
puts Ara5529.welcome("Allyson", lang)
