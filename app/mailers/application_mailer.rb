class ApplicationMailer < ActionMailer::Base
  default from: 'user@realdomain.com' # change this address when you use this in production
  layout 'mailer'
end
