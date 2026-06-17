require "discordrb"

class RefreshExpiredDiscordAttachmentUrls
  def self.call(diary)
    new(diary).call
  end

  def initialize(diary)
    @diary = diary
    @bot = Discordrb::Bot.new(token: ENV.fetch("DISCORD_BOT_TOKEN"))
    @channel = @bot.channel(ENV.fetch("CHANNEL_ID"))
  end

  def call
    @diary.diary_entries.includes(:diary_attachments).each do |entry|
      next unless entry.diary_attachments.any?(&:broken?)

      refresh_entry_attachments(entry)
    end
  end

  private

  def refresh_entry_attachments(entry)
    message = @channel.load_message(entry.discord_message_id)

    message.attachments.each do |discord_attachment|
      diary_attachment = entry.diary_attachments.find_by(
        discord_attachment_id: discord_attachment.id.to_s
      )

      next unless diary_attachment

      diary_attachment.update!(url: discord_attachment.url)
    end
  end
end
