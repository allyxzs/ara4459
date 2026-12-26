# Command-line demo for ARA 4459 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4459"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4459.summary(lang)
puts Ara4459.privacy_note(lang)
puts
puts "== Ideas =="
Ara4459::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4459.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4459.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4459.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4459::Task.new("venue", true), Ara4459::Task.new("cake")]
guests = [Ara4459::Guest.new("Ana", 1, true), Ara4459::Guest.new("Bob", 1)]
moments = [Ara4459::Moment.new("19:00", "arrival"), Ara4459::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4459.tasks_done(tasks)}/#{tasks.size} (#{Ara4459.progress(Ara4459.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4459.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4459.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4459.budget_share(195.5, guests.size)}"
puts Ara4459.retrospective(moments, lang)
puts Ara4459.welcome("Allyson", lang)
