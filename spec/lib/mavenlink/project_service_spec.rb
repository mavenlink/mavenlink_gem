require "spec_helper"

describe Mavenlink::ProjectService, stub_requests: true, type: :model do
  it_should_behave_like "model", "project_services"

  describe "attributes" do
    it { is_expected.to respond_to :id }
    it { is_expected.to respond_to :workspace_id }
    it { is_expected.to respond_to :service_id }
    it { is_expected.to respond_to :name }
    it { is_expected.to respond_to :amount_in_cents }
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
      is_expected.to match_array(%w[workspace_id service_id name amount_in_cents external_reference])
    end
  end

  describe ".update_attributes" do
    let(:subject) { described_class.update_attributes }

    it "includes expected attributes" do
      is_expected.to match_array(%w[name amount_in_cents external_reference])
    end
  end
end
