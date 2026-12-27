class AddOriginCountriesToShows < ActiveRecord::Migration[8.1]
  def change
    add_column :shows,
               :origin_countries,
               :string,
               array: true,
               null: false,
               default: [],
               comment: "ISO 3166-1 country codes from TMDB"
  end
end
