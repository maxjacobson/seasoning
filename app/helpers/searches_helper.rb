module SearchesHelper
  def ambiguous_result_titles(titles)
    titles
      .tally
      .filter_map { |title, count| title.downcase if count > 1 }
      .to_set
  end
end
