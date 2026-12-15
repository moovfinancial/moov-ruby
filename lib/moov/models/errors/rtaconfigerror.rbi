# typed: true
# frozen_string_literal: true


class Moov::Models::Errors::RTAConfigError
  extend ::Crystalline::MetadataFields::ClassMethods
end


class Moov::Models::Errors::RTAConfigError
  def notifications_enabled(); end
  def notifications_enabled=(str_); end
  def notification_url(); end
  def notification_url=(str_); end
  def server_capem(); end
  def server_capem=(str_); end
  def decisions_enabled(); end
  def decisions_enabled=(str_); end
  def decision_url(); end
  def decision_url=(str_); end
  def response_deadline_ms(); end
  def response_deadline_ms=(str_); end
  def fallback(); end
  def fallback=(str_); end
  def ledger_type(); end
  def ledger_type=(str_); end
  def raw_response(); end
  def raw_response=(str_); end
end
