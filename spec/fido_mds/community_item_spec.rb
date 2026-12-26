# frozen_string_literal: true

RSpec.describe FidoMds::CommunityItem do
  subject do
    described_class.new('aaguid', attrs)
  end

  let(:attrs) do
    {
      'name' => 'Community Item',
      'icon_light' => 'icon_path',
      'icon_dark' => 'icon_path'
    }
  end

  its(:aaguid) { is_expected.to eq 'aaguid' }
  its(:name) { is_expected.to be_a String }
  its(:name) { is_expected.to eq subject.name('en-US') }
  it { expect(subject.name('en-US')).to be_a String }
  it { expect(subject.icon('ja-JP')).to be_a String }
  its(:icon) { is_expected.to be_a String }
  its(:icon) { is_expected.to eq subject.icon(:light) }
  it { expect(subject.icon(:light)).to be_a String }
  it { expect(subject.icon(:dark)).to be_a String }
  its(:provider_logo) { is_expected.to be_nil }
  it { expect(subject.provider_logo(:light)).to be_nil }
  it { expect(subject.provider_logo(:dark)).to be_nil }
end
