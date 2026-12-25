# Command-line demo for ARA 4101 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4101"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4101.summary(lang)
puts Ara4101.privacy_note(lang)
puts
puts "== Ideas =="
Ara4101::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4101.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4101.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4101.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4101::Task.new("venue", true), Ara4101::Task.new("cake")]
guests = [Ara4101::Guest.new("Ana", 1, true), Ara4101::Guest.new("Bob", 1)]
moments = [Ara4101::Moment.new("19:00", "arrival"), Ara4101::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4101.tasks_done(tasks)}/#{tasks.size} (#{Ara4101.progress(Ara4101.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4101.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4101.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4101.budget_share(195.5, guests.size)}"
puts Ara4101.retrospective(moments, lang)
puts Ara4101.welcome("Allyson", lang)
