class ContactInquiriesController < ApplicationController
  def create
    @contact_inquiry = ContactInquiry.new(contact_inquiry_params)
    
    respond_to do |format|
      if @contact_inquiry.save
        # TODO: Send email notification
        format.turbo_stream do
          render turbo_stream: turbo_stream.replace(
            "contact_form",
            partial: "contact_inquiries/success"
          )
        end
        format.html { redirect_to root_path(anchor: "contact"), notice: "Thank you! We'll be in touch soon." }
      else
        format.turbo_stream do
          render turbo_stream: turbo_stream.replace(
            "contact_form",
            partial: "contact_inquiries/form",
            locals: { contact_inquiry: @contact_inquiry }
          )
        end
        format.html { render "pages/home", status: :unprocessable_entity }
      end
    end
  end
  
  private
  
  def contact_inquiry_params
    params.require(:contact_inquiry).permit(:name, :email, :phone, :message, :service_type)
  end
end