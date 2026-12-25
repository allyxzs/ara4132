# Command-line demo for ARA 4132 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4132"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4132.summary(lang)
puts Ara4132.privacy_note(lang)
puts
puts "== Ideas =="
Ara4132::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4132.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4132.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4132.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4132::Task.new("venue", true), Ara4132::Task.new("cake")]
guests = [Ara4132::Guest.new("Ana", 1, true), Ara4132::Guest.new("Bob", 1)]
moments = [Ara4132::Moment.new("19:00", "arrival"), Ara4132::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4132.tasks_done(tasks)}/#{tasks.size} (#{Ara4132.progress(Ara4132.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4132.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4132.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4132.budget_share(195.5, guests.size)}"
puts Ara4132.retrospective(moments, lang)
puts Ara4132.welcome("Allyson", lang)
