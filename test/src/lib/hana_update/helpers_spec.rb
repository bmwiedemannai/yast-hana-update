# -*- encoding: utf-8 -*-
# Copyright (c) [2026] SUSE LLC
#
# All Rights Reserved.
#
# This program is free software; you can redistribute it and/or modify it
# under the terms of version 2 of the GNU General Public License as published
# by the Free Software Foundation.
#
# This program is distributed in the hope that it will be useful, but WITHOUT
# ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
# FITNESS FOR A PARTICULAR PURPOSE.  See the GNU General Public License for
# more details.
#
# You should have received a copy of the GNU General Public License along
# with this program; if not, contact SUSE LLC.
#
# To contact SUSE LLC about this file by physical or electronic mail, you may
# find current contact information at www.suse.com.

require_relative '../../../test_helper'
require 'hana_update/helpers'

Yast.import 'UI'

describe HANAUpdater::HelpersClass do
  describe '#render_template' do
    let(:hana_instances) do
      [{ host: 'hana01', site: 'NUREMBERG', version_before: '2.00.1', version_after: '2.00.2' }]
    end
    let(:attr_output) { [['Host', 'clone_state'], ['hana01', 'PROMOTED']] }

    [false, true].each do |text_mode|
      it "renders a template in #{text_mode ? 'text' : 'graphical'} mode" do
        allow(Yast::UI).to receive(:TextMode).and_return(text_mode)
        result = HANAUpdater::Helpers.render_template('summary', binding)
        expect(result).to include('hana01', '2.00.2', 'PROMOTED')
      end
    end
  end
end
