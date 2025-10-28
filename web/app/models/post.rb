class Post < ApplicationRecord
  after_commit :enqueue_post_job

  private

  def enqueue_post_job
    PostMessageJob.set(wait: 30.seconds).perform_later(self.id)
  end
end
