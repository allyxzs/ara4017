# Command-line demo for ARA 4017 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4017"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4017.summary(lang)
puts Ara4017.privacy_note(lang)
puts
puts "== Ideas =="
Ara4017::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4017.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4017.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4017.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4017::Task.new("venue", true), Ara4017::Task.new("cake")]
guests = [Ara4017::Guest.new("Ana", 1, true), Ara4017::Guest.new("Bob", 1)]
moments = [Ara4017::Moment.new("19:00", "arrival"), Ara4017::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4017.tasks_done(tasks)}/#{tasks.size} (#{Ara4017.progress(Ara4017.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4017.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4017.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4017.budget_share(195.5, guests.size)}"
puts Ara4017.retrospective(moments, lang)
puts Ara4017.welcome("Allyson", lang)
