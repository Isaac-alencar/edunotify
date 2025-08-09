module Message::Searchable
  extend ActiveSupport::Concern
  include ActiveRecord::Sanitization::ClassMethods

  class_methods do
    def search(query)
      return all if query.blank?

      words = query.strip.split(/\s+/)

      params = []
      conditions = []

      words.each do |word|
        word = sanitize_sql_like(word)

        conditions << "(title LIKE ? OR content LIKE ? OR title LIKE ? OR content LIKE ?)"
        params.concat([ "#{word}%", "#{word}%", "%#{word}%", "%#{word}%" ])
      end

      where_clause = conditions.join(" AND ")

      query_escaped = sanitize_sql_like(query.strip)

      rank_sql = <<~SQL
        CASE
          WHEN LOWER(title) = LOWER(#{ActiveRecord::Base.connection.quote(query_escaped)}) THEN 1
          WHEN LOWER(title) LIKE LOWER(#{ActiveRecord::Base.connection.quote(query_escaped)}) THEN 2
          WHEN LOWER(title) LIKE LOWER(#{ActiveRecord::Base.connection.quote("#{query_escaped}%")}) THEN 3
          WHEN LOWER(content) LIKE LOWER(#{ActiveRecord::Base.connection.quote("%#{query_escaped}%")}) THEN 4
          ELSE 5
        END
      SQL

      where(where_clause, *params).select("messages.*, #{rank_sql} AS rank").order("rank ASC, LENGTH(title) ASC, created_at DESC")
    end
  end
end
