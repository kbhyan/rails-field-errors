# html_tag: the rendered HTML of the field itself
# instance: the field helper context object for a specific attribute, an instance of ActionView::Helpers::InstanceTag
ActionView::Base.field_error_proc = Proc.new do |html_tag, instance|
  # parse the element HTML using Nokogiri (built-in with Rails)
  doc = Nokogiri::HTML.fragment(html_tag)
  element = doc.children.first

  # skip non-input elements
  tag_name = element&.name&.downcase
  next html_tag.html_safe unless %w[input select textarea img].include?(tag_name)

  # extract error message from the model instance, skip if no errors
  error_text = Array(instance.error_message).first
  next html_tag.html_safe if error_text.blank?

  # prepare tailwind classes for both the errored field and the error message
  extra_classes = "border-rose-500 focus:border-rose-500 focus:ring-rose-500"
  error_message_classes = "mt-1 text-xs font-medium text-rose-600 dark:text-rose-400"

  # add error classes to the original input element
  element["class"] = [ element["class"], extra_classes ].compact.join(" ")
  invalid_input_tag = doc.to_html

  # append the error message in a <small> tag after the original input field
  # and mark the whole thing as html_safe to avoid escaping
  %(#{invalid_input_tag}<small class="#{error_message_classes}">#{html_escape(error_text)}</small>).html_safe
end
