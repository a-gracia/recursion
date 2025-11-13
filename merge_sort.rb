def merge_sort(array)
  n = array.length
  if [0,1].include? n
    array
  elsif n == 2
    array[0]<array[1] ? [array[0], array[1]] : [array[1], array[0]]
  else
    left_array = array.slice(0,n/2)
    right_array = array.slice(n/2,n)
    sorted_left_array = merge_sort(left_array)
    sorted_right_array = merge_sort(right_array)

    merged_array = []

    sorted_left_array.each do |left_el|
      sorted_right_array.each do |right_el|
        if left_el < right_el
          merged_array << left_el unless merged_array.count(left_el) == array.count(left_el)
          break
        else
          # Cambiar el unles con include por unless con count del total
          merged_array << right_el unless merged_array.count(right_el) == array.count(right_el)
        end
      end
    end

    remaining_array = sorted_left_array + sorted_right_array - merged_array

    merged_array + remaining_array
  end

    
end

p merge_sort([])
p merge_sort([73])
p merge_sort([1, 2, 3, 4, 5])
p merge_sort([3, 2, 1, 13, 8, 5, 0, 1])
p merge_sort([105, 79, 100, 110])