namespace :cfp do
  desc "Print the emails of everyone with a proposal (draft or submitted) in the primary CFP"
  task cancellation_recipients: :environment do
    emails = User.joins(:proposals)
      .where(proposals: {cfp_id: CFP.primary.id})
      .distinct
      .order(:email)
      .pluck(:email)

    $stdout.puts "# #{emails.size} recipients for #{CFP.primary.id}"
    $stdout.puts emails.join(", ")
  end
end
