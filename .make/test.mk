####################################################
## Testing utility commands
####################################################

# default variables
TEST_LOG ?= true

.PHONY: test
test: test.validate test.workflows test.validate.workflows ## Runs validate, workflows and validates the workflows e.g. make test

.PHONY: test.validate
test.validate: ## Validates CI, e.g. make test.validate
	@echo "Validating CI..."
	ruby tests/ci_validation_test.rb

.PHONY: test.workflows
test.workflows: ## Tests the workflows CI, e.g. make test.workflows
	@echo "Testing workflows..."
	ruby test/go_workflow_contract_test.rb
	ruby test/python_workflow_contract_test.rb

.PHONY: test.validate.workflows
test.validate.workflows: ## Validates the workflows, e.g. make test.validate.workflows
	@echo "Validating workflows..."
	ruby scripts/validate-ci-templates.rb
	ruby test/go_workflow_contract_test.rb
	ruby test/python_workflow_contract_test.rb
	bash tests/test_python_packager_contract.sh
