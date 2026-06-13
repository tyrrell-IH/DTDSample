require "discordrb"

namespace :discord_bot do
  desc "Fetch messages from Discord"
  task fetch_messages: :environment do
    bot = Discordrb::Bot.new token: ENV["DISCORD_BOT_TOKEN"]
    channel = bot.channel ENV["CHANNEL_ID"]
    last_message_id = DiaryEntry.maximum(:discord_message_id)
    messages = channel.history(100, nil, last_message_id)

    messages_per_date = messages.group_by { |m| m.timestamp.to_date }
    messages_per_date.each do |date, discord_messages|
      diary = Diary.find_or_create_by!(date: date)

      discord_messages.each do |message|
        entry = diary.diary_entries.find_or_create_by!(discord_message_id: message.id.to_s) do |entry|
          entry.content = message.content
          entry.posted_at = message.timestamp
        end
        message.attachments.each_with_index do |attachment, index|
          entry.diary_attachments.create!(
            url: attachment.url,
            content_type: attachment.content_type,
            file_name: attachment.filename,
            position: index,
            discord_attachment_id: attachment.id
          )
        end
      end
    end
  end
end
