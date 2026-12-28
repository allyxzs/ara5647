# Command-line demo for ARA 5647 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5647"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5647.summary(lang)
puts Ara5647.privacy_note(lang)
puts
puts "== Ideas =="
Ara5647::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5647.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5647.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5647.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5647::Task.new("venue", true), Ara5647::Task.new("cake")]
guests = [Ara5647::Guest.new("Ana", 1, true), Ara5647::Guest.new("Bob", 1)]
moments = [Ara5647::Moment.new("19:00", "arrival"), Ara5647::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5647.tasks_done(tasks)}/#{tasks.size} (#{Ara5647.progress(Ara5647.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5647.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5647.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5647.budget_share(195.5, guests.size)}"
puts Ara5647.retrospective(moments, lang)
puts Ara5647.welcome("Allyson", lang)
