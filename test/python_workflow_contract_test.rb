require 'minitest/autorun'
require 'yaml'

class PythonWorkflowContractTest < Minitest::Test
  ROOT = File.expand_path('..', __dir__)
  ACTION_PATH = File.join(ROOT, '.github/actions/python-test/action.yml')
  POSTGRES_WORKFLOW_PATH = File.join(ROOT, '.github/workflows/python-test-with-postgres.yml')

  # Composite action inputs are always strings, so `if: ${{ inputs.upload-coverage }}`
  # is true for "false". Every coverage step must compare against 'true'.
  def test_composite_action_coverage_steps_compare_upload_coverage_to_true
    steps = YAML.load_file(ACTION_PATH).fetch('runs').fetch('steps')
    coverage_steps = steps.select { |step| step['if'].to_s.include?('inputs.upload-coverage') }

    refute_empty coverage_steps
    coverage_steps.each do |step|
      assert_match(/inputs\.upload-coverage == 'true'/, step['if'], "step '#{step['name']}'")
    end
  end

  def test_postgres_workflow_forwards_codecov_token_to_action
    source = File.read(POSTGRES_WORKFLOW_PATH)
    workflow = YAML.load_file(POSTGRES_WORKFLOW_PATH)
    secrets = (workflow['on'] || workflow[true]).fetch('workflow_call').fetch('secrets')

    assert_includes secrets.keys, 'codecov_token'
    assert_includes source, '"codecov_token": "${{ secrets.codecov_token }}"'
  end
end
