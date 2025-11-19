namespace :assets do
  desc "Copy icon fonts to builds"
  task copy_fonts: :environment do
    fonts_mapping = {
      "node_modules/@fortawesome/fontawesome-free/webfonts" => "app/assets/builds/webfonts",
      "node_modules/@mdi/font/fonts" => "app/assets/builds/fonts",
      "node_modules/themify-icons/themify-icons/fonts" => "app/assets/builds/fonts",
      "node_modules/typicons.font/src/font" => "app/assets/builds/font",
      "node_modules/simple-line-icons/fonts" => "app/assets/builds/fonts"
    }

    fonts_mapping.each do |source, target|
      source_path = Rails.root.join(source)
      target_path = Rails.root.join(target)

      if Dir.exist?(source_path)
        FileUtils.mkdir_p(target_path)
        FileUtils.cp_r("#{source_path}/.", target_path)
        puts "✓ Copied fonts from #{source}"
      else
        puts "⨯ Source not found: #{source}"
      end
    end

    puts "Fonts copied successfully!"
  end
end
