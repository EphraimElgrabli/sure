# frozen_string_literal: true

module ProviderAccountsHelper
  # Providers report an account's type as their own code. Known codes are named
  # in the user's language; any other is title-cased.
  def provider_account_type_label(account_type)
    key = account_type.to_s.underscore.parameterize(separator: "_")
    return account_type&.titleize if key.blank?

    t("providers.account_types.#{key}", default: account_type.titleize)
  end
end
