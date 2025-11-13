def fibs(n, result = [])
  n.times do |i|
    if [0,1].include? i
      result << i 
    else
      result << result[i-2] + result[i-1]
    end
  end
  
  result
end

def fibs_rec(n, result = [])
 
  m = n-1 # number of elements
  if m == 0
    result[0] = 0
  elsif m==1
    result[0] = 0
    result[1] = 1
  elsif m < 0
    return result
  else
    result[m] = fibs_rec(m-1,result)[m-2] + fibs_rec(m,result)[m-1]
  end

  result

end

p fibs_rec(8)

