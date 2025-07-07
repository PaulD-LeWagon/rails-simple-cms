class RichTextInput < SimpleForm::Inputs::Base
  def input(wrapper_options)
    @builder.rich_text_area(attribute_name, input_html_options)
  end
end
