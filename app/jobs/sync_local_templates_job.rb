# frozen_string_literal: true

class SyncLocalTemplatesJob < ApplicationJob
  queue_as :default

  def perform
    job_run = SyncJobRun.create_for_job("local_sync")

    begin
      Rails.logger.info("Starting local template sync")

      scanner = LocalTemplateScanner.new
      result = scanner.sync_local_templates!

      Rails.logger.info("Local template sync completed: #{result[:created]} created, #{result[:updated]} updated, #{result[:removed]} removed")

      job_run.complete!(result)

      # After syncing local templates, sync community templates
      SyncCommunityTemplatesJob.perform_later

      result
    rescue StandardError => exception
      Rails.logger.error("Local template sync failed: #{exception.message}")
      job_run.fail!(exception.message)
      raise
    end
  end
end
