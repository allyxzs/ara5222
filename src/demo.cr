# Command-line demo for ARA 5222 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5222"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5222.summary(lang)
puts Ara5222.privacy_note(lang)
puts
puts "== Ideas =="
Ara5222::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5222.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5222.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5222.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5222::Task.new("venue", true), Ara5222::Task.new("cake")]
guests = [Ara5222::Guest.new("Ana", 1, true), Ara5222::Guest.new("Bob", 1)]
moments = [Ara5222::Moment.new("19:00", "arrival"), Ara5222::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5222.tasks_done(tasks)}/#{tasks.size} (#{Ara5222.progress(Ara5222.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5222.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5222.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5222.budget_share(195.5, guests.size)}"
puts Ara5222.retrospective(moments, lang)
puts Ara5222.welcome("Allyson", lang)
