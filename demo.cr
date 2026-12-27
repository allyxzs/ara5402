# Command-line demo for ARA 5402 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5402"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5402.summary(lang)
puts Ara5402.privacy_note(lang)
puts
puts "== Ideas =="
Ara5402::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5402.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5402.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5402.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5402::Task.new("venue", true), Ara5402::Task.new("cake")]
guests = [Ara5402::Guest.new("Ana", 1, true), Ara5402::Guest.new("Bob", 1)]
moments = [Ara5402::Moment.new("19:00", "arrival"), Ara5402::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5402.tasks_done(tasks)}/#{tasks.size} (#{Ara5402.progress(Ara5402.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5402.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5402.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5402.budget_share(195.5, guests.size)}"
puts Ara5402.retrospective(moments, lang)
puts Ara5402.welcome("Allyson", lang)
