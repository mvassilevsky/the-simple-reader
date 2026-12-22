require 'test_helper'

class UpdateFeedsJobTest < ActiveJob::TestCase
  test "enqueues an update for every feed" do
    assert_enqueued_jobs Feed.count, only: UpdateFeedJob do
      UpdateFeedsJob.perform_now
    end
  end
end
