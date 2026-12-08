# frozen_string_literal: true

require "test_helper"

class ProviderAccountsHelperTest < ActionView::TestCase
  test "provider_account_type_label names known codes and title-cases the rest" do
    assert_equal "Credit Card", provider_account_type_label("credit_card")
    assert_equal "Hedge Fund", provider_account_type_label("hedge_fund")
    assert_nil provider_account_type_label(nil)

    I18n.with_locale(:he) do
      assert_equal I18n.t("providers.account_types.checking"), provider_account_type_label("CHECKING")
      assert_equal "Hedge Fund", provider_account_type_label("hedge_fund")
    end
  end
end
