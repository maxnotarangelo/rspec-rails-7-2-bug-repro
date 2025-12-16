class Author < ApplicationRecord
  has_one_attached :avatar

  after_commit :run_job

  def run_job
    ExampleJob.new.perform
  end
end
