# frozen_string_literal: true

require 'yaml'

# Module that can be included (mixin) to take and output Yaml data
module YamlBuddy
  def take_yaml(yml)
    # yml is a string
    yml = YAML.safe_load(yml)
    headers = yml.first.keys
    @data = []
    @data << headers.join("\t")
    yml.each do |row|
      # 確保輸出順序與 header 一致
      values = headers.map { |h| row[h] }
      @data << values.join("\t")
    end
  end

  def to_yaml
    @data.to_yaml
  end
end
