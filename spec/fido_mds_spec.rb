# frozen_string_literal: true

RSpec.describe FidoMds do
  describe '.preload' do
    subject { described_class.preload }

    it { is_expected.not_to be_nil }
  end

  describe '.find' do
    subject { described_class.find('fbfc3007-154e-4ecc-8c0b-6e020557d7bd') }

    its(:name) { is_expected.to eq 'Apple Passwords' }
  end

  describe '.community_list' do
    subject { described_class.community_list }

    it { is_expected.not_to be_nil }
    it do
      expect(
        subject.all? { |_, item| item.is_a?(FidoMds::CommunityItem) }
      ).to be_truthy
    end
  end

  describe '.official_list' do
    subject { described_class.official_list }

    it { is_expected.not_to be_nil }
    it do
      expect(
        subject.all? { |_, item| item.is_a?(FidoMds::OfficialItem) }
      ).to be_truthy
    end
  end
end
