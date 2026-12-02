# Copyright IBM Corp. 2026
# SPDX-License-Identifier: BUSL-1.1


mock "tfplan/v2" {
  module {
    source = "./mocks/policy-success-instance-with-allowed-profile-arn-param/mock-tfplan-v2.sentinel"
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

param "IamInstanceProfileArnList" {
  value = ["arn:aws:iam::123456789012:instance-profile/ec2-instance-profile-name"]
}

test {
  rules = {
    main = true
  }
}