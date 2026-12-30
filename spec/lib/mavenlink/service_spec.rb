require "spec_helper"

describe Mavenlink::Service, stub_requests: true, type: :model do
  it_should_behave_like "model", "services"

  describe "attributes" do
    it { is_expected.to respond_to :id }
    it { is_expected.to respond_to :name }
    it { is_expected.to respond_to :description }
    it { is_expected.to respond_to :external_reference_id }
    it { is_expected.to respond_to :revenue_recognition_method_name }
    it { is_expected.to respond_to :archived }
    it { is_expected.to respond_to :created_at }
    it { is_expected.to respond_to :updated_at }
    it { is_expected.to respond_to :external_reference_ids }
  end

  describe "associations" do
    it { is_expected.to respond_to :external_references }
  end

  describe ".create_attributes" do
    let(:subject) { described_class.create_attributes }

    it "includes expected attributes" do
      is_expected.to match_array(%w[name description external_reference_id revenue_recognition_method_name archived external_reference])
    end
  end

  describe ".update_attributes" do
    let(:subject) { described_class.update_attributes }

    it "includes expected attributes" do
      is_expected.to match_array(%w[name description external_reference_id revenue_recognition_method_name archived external_reference])
    end
  end
end
