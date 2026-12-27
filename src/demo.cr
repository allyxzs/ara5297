# Command-line demo for ARA 5297 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5297"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5297.summary(lang)
puts Ara5297.privacy_note(lang)
puts
puts "== Ideas =="
Ara5297::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5297.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5297.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5297.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5297::Task.new("venue", true), Ara5297::Task.new("cake")]
guests = [Ara5297::Guest.new("Ana", 1, true), Ara5297::Guest.new("Bob", 1)]
moments = [Ara5297::Moment.new("19:00", "arrival"), Ara5297::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5297.tasks_done(tasks)}/#{tasks.size} (#{Ara5297.progress(Ara5297.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5297.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5297.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5297.budget_share(195.5, guests.size)}"
puts Ara5297.retrospective(moments, lang)
puts Ara5297.welcome("Allyson", lang)
