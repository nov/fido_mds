# frozen_string_literal: true

RSpec.describe FidoMds::OfficialItem do
  subject do
    described_class.new('aaguid', attrs)
  end

  let(:attrs) do
    {
      'friendlyNames' => {
        'en-US' => 'Official Item'
      },
      'icon' => 'data:image/svg+xml;...',
      'iconDark' => 'data:image/svg+xml;...',
      'providerLogoLight' => 'data:image/svg+xml;...',
      'providerLogoDark' => 'data:image/svg+xml;...'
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
  its(:provider_logo) { is_expected.to be_a String }
  its(:provider_logo) { is_expected.to eq subject.provider_logo(:light) }
  it { expect(subject.provider_logo(:light)).to be_a String }
  it { expect(subject.provider_logo(:dark)).to be_a String }
end
