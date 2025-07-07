Faker::Config.random = Random.new(42)
Page.destroy_all

pages = ["home", "about", "services", "contact", "privacy", "terms", "sitemap"]

pages.each_with_index do |page_name, i|

  # Generate a random title for the page
  title = page_name.titleize
  # Ensure the title is clean and formatted correctly
  title = title.gsub(/[^a-zA-Z0-9\s]/, "").gsub(/\s+/, " ").strip.titleize
  # Randomly determine if the page is published
  is_published = [true, true, false].sample
  # Create a new Page with the generated title and random attributes
  page = Page.new(
    title: title,
    slug: title.slugify,
    body: "#{Faker::Name.unique.name} #{Faker::Company.unique.bs} #{Faker::Lorem.paragraphs(number: Random.new.rand(3..7)).join("\n\n")}",
    order: i + 1,
    published: is_published,
    template_name: ["default", "sidebar_left", "sidebar_right"].sample,
    published_at: is_published ? Time.current : nil,
    parent_id: nil,
  )
  page.build_seo_meta
  # Ensure the SEO meta is built for the page
  page.seo_meta.meta_title = title
  page.seo_meta.meta_description = (Faker::Lorem.sentence(word_count: Random.new.rand(10..20), supplemental: true))[0..160]
  page.seo_meta.keywords = Faker::Lorem.words(number: Random.new.rand(3..5)).join(", ").titleize
  page.seo_meta.og_title = title
  page.seo_meta.og_description = Faker::Lorem.sentence(word_count: Random.new.rand(10..20), supplemental: true)
  page.seo_meta.og_image_url = Faker::LoremFlickr.image(size: "1000x500", search_terms: [["London", "Paris", "Manila", "Tokyo", "Los Angeles", "Manhatton"].sample(2)])
  page.seo_meta.canonical_url = "https://localhost/#{page.slug}"
  page.seo_meta.noindex = false
  page.seo_meta.nofollow = false
  # page.seo_meta.og_image =Faker::LoremFlickr.image(size: "250x125")
  # page.seo_meta.og_type = "website" # Default Open Graph type
  # page.seo_meta.og_locale = "en_GB" # Default Open Graph locale
  # page.seo_meta.robots = "index, follow"
  page.save!

  # Create a random number of content blocks for each page
  # Ensure the content blocks are created with a random order and type
  Random.new.rand(1..5).times do |j|
    ContentBlock.create(
      page: page,
      order: j + 1,
      name: Faker::Lorem.words(number: 1).join(" ").strip.titleize,
      content: Faker::Lorem.paragraphs(number: Random.new.rand(5..7)).join("\n\n"),
      block_type: %w[text image video audio file link quote code list table].sample,
    )
  end
  puts "Created Page: #{page.title} with #{page.content_blocks.count} Content Blocks"
end
