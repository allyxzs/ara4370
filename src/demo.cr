# Command-line demo for ARA 4370 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4370"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4370.summary(lang)
puts Ara4370.privacy_note(lang)
puts
puts "== Ideas =="
Ara4370::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4370.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4370.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4370.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4370::Task.new("venue", true), Ara4370::Task.new("cake")]
guests = [Ara4370::Guest.new("Ana", 1, true), Ara4370::Guest.new("Bob", 1)]
moments = [Ara4370::Moment.new("19:00", "arrival"), Ara4370::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4370.tasks_done(tasks)}/#{tasks.size} (#{Ara4370.progress(Ara4370.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4370.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4370.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4370.budget_share(195.5, guests.size)}"
puts Ara4370.retrospective(moments, lang)
puts Ara4370.welcome("Allyson", lang)
