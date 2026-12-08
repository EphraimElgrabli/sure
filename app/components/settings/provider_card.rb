class Settings::ProviderCard < ApplicationComponent
  MATURITY_LABELS = {
    beta: "settings.providers.maturity.beta",
    alpha: "settings.providers.maturity.alpha"
  }.freeze

  def self.maturity_label(maturity)
    key = MATURITY_LABELS[maturity&.to_sym]
    I18n.t(key) if key
  end

  def initialize(provider_key:, name:, tagline: nil, region: nil, kinds: nil, tier: nil, maturity: :stable, external_link: nil)
    @provider_key = provider_key
    @name         = name
    @tagline      = tagline
    @region       = region
    @kinds        = Array(kinds).compact
    @tier         = tier
    @maturity     = maturity.to_sym
    @external_link = external_link
  end

  attr_reader :provider_key, :name, :tagline, :external_link

  def maturity_label
    self.class.maturity_label(@maturity)
  end

  def meta_line
    [
      meta_label(:regions, @region),
      @kinds.map { |kind| meta_label(:kinds, kind) }.join(" / "),
      meta_label(:tiers, @tier)
    ].compact_blank.join(" · ")
  end

  def connect_path
    helpers.connect_form_settings_providers_path(provider_key: @provider_key)
  end

  def filter_data
    {
      providers_filter_target: "card",
      provider_name: @name.to_s.downcase,
      provider_region: @region.to_s.downcase,
      provider_kind: @kinds.map { |kind| kind.to_s.downcase }.join(" ")
    }
  end

  private
    # Display only: the filters above match on the raw values. Values without a
    # translation, such as country codes, show as they are.
    def meta_label(group, value)
      key = value.to_s.parameterize(separator: "_")
      return value if key.blank?

      I18n.t("settings.providers.card_meta.#{group}.#{key}", default: value.to_s)
    end
end
