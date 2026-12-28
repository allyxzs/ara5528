# Command-line demo for ARA 5528 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5528"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5528.summary(lang)
puts Ara5528.privacy_note(lang)
puts
puts "== Ideas =="
Ara5528::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5528.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5528.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5528.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5528::Task.new("venue", true), Ara5528::Task.new("cake")]
guests = [Ara5528::Guest.new("Ana", 1, true), Ara5528::Guest.new("Bob", 1)]
moments = [Ara5528::Moment.new("19:00", "arrival"), Ara5528::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5528.tasks_done(tasks)}/#{tasks.size} (#{Ara5528.progress(Ara5528.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5528.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5528.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5528.budget_share(195.5, guests.size)}"
puts Ara5528.retrospective(moments, lang)
puts Ara5528.welcome("Allyson", lang)
