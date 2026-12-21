class UpdateFeedJob < ApplicationJob
  queue_as :default

  # UpdateFeedsJob enqueues this for every feed each hour, so a feed that can't be
  # fetched right now (timeout, TLS error, deleted feed...) is simply tried again next
  # hour. Log and drop the failure instead of keeping a failed job row every hour.
  discard_on StandardError do |job, error|
    Rails.logger.warn(
      "UpdateFeedJob skipped feed #{job.arguments.first}: #{error.class}: #{error.message}"
    )
  end

  def perform(feed_id)
    Feed.find(feed_id).parse_and_save
  end
end
