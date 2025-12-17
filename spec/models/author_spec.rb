require 'rails_helper'

RSpec.describe Author, type: :model do
  it "runs after_commit hook once" do
    example_job = instance_double(ExampleJob)
    allow(ExampleJob).to receive(:new).and_return(example_job)
    allow(example_job).to receive(:perform)

    described_class.create!(
      name: "John Doe",
      avatar: File.open(Rails.root.join("spec/fixtures/example.txt")),
    )

    expect(example_job).to have_received(:perform).once
  end
end
