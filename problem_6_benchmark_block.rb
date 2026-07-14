def measure_time
  start_time = Time.now

  yield

  end_time = Time.now

  puts "Execution time: #{end_time - start_time} seconds"
end

measure_time do
  sleep(1)
end