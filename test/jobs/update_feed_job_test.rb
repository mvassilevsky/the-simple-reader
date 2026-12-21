require 'test_helper'

class UpdateFeedJobTest < ActiveJob::TestCase
  test "drops the job instead of failing when the feed can't be updated" do
    assert_nothing_raised do
      UpdateFeedJob.perform_now(-1) # no such feed: ActiveRecord::RecordNotFound
    end
  end
end
