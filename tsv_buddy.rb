# frozen_string_literal: true

# Module that can be included (mixin) to take and output TSV data
module TsvBuddy
  def parse_line(line, headers, idx)
    cols = line.chomp.split("\t")
    return cols if idx.zero?

    headers.zip(cols).to_h
  end

  # Converts a String with TSV data into internal data structure @data
  # arguments: tsv - a String in TSV format
  # returns: nothing
  def take_tsv(tsv)
    headers = nil
    @data = [] # 用 @data 可以在方法結束後繼續透過物件使用此資料，如果是 rows 就不行
    tsv.each_line.with_index do |line, idx|
      idx.zero? ? headers = parse_line(line, headers, idx) : @data << parse_line(line, headers, idx)
    end
  end

  # Converts @data into tsv string
  # arguments: none
  # returns: String in TSV format
  def to_tsv
    "#{@data.join("\n")}\n"
  end
end
