# Copyright IBM Corp. 2026
# SPDX-License-Identifier: BUSL-1.1

mock "tfplan/v2" {
  module {
    source = "./mocks/policy-success-vault-deny-policy-with-aws-principal/mock-tfplan-v2.sentinel"
  }
}

mock "tfconfig/v2" {
  module {
    source = "./mocks/policy-success-vault-deny-policy-with-aws-principal/mock-tfconfig-v2.sentinel"
  }
}

mock "tfresources" {
  module {
    source = "../../../../modules/tfresources/tfresources.sentinel"
  }
}

mock "report" {
  module {
    source = "../../../../modules/mocks/report/report.sentinel"
  }
}

param "principalArnList" {
  value = ["arn:aws:iam::123456789012:role/admin", "arn:aws:iam::123456789012:role/ops"]
}

test {
  rules = {
    main = false
  }
}