# Command-line demo for ARA 5253 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5253"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5253.summary(lang)
puts Ara5253.privacy_note(lang)
puts
puts "== Ideas =="
Ara5253::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5253.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5253.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5253.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5253::Task.new("venue", true), Ara5253::Task.new("cake")]
guests = [Ara5253::Guest.new("Ana", 1, true), Ara5253::Guest.new("Bob", 1)]
moments = [Ara5253::Moment.new("19:00", "arrival"), Ara5253::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5253.tasks_done(tasks)}/#{tasks.size} (#{Ara5253.progress(Ara5253.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5253.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5253.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5253.budget_share(195.5, guests.size)}"
puts Ara5253.retrospective(moments, lang)
puts Ara5253.welcome("Allyson", lang)
