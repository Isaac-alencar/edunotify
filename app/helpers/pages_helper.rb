module PagesHelper
  def category_badge(category)
    return unless category

    label = category.name
    style_class = category_color_class(category.slug)

    tag.span "#{label}", class: "badge #{style_class} text-xs font-medium"
  end

  private

  def category_color_class(slug)
    case slug
    when "announcements"              then "badge-info"
    when "academic-calendar"          then "badge-primary"
    when "class-cancellations"        then "badge-error"
    when "exam-notices"               then "badge-warning"
    when "results-grades"             then "badge-success"
    when "events-activities"          then "badge-secondary"
    when "clubs-societies"            then "badge-accent"
    when "lost-and-found"             then "badge-neutral"
    when "fee-payment"                then "badge-warning"
    when "library-notices"            then "badge-info"
    when "career-opportunities"       then "badge-success"
    when "health-safety"              then "badge-error"
    when "it-support"                 then "badge-primary"
    when "housing-facilities"         then "badge-secondary"
    when "student-council"            then "badge-accent"
    else "badge-outline"
    end
  end
end
