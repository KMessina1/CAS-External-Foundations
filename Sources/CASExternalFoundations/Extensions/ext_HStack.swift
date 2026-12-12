/*-------------------------------------------------------------------------------------------------------------------------
     File: ext_HStack.swift
   Author: Kevin Messina
  Created: 12/12/26
 Modified: 12/12/2026 04:14 PM EST
  Version: 2
   Source: CODEX: (GPT-6 (Sol)) 🤖AI Code a portion or all of this code.

©2026 Creative App Solutions, LLC. - All Rights Reserved.
--------------------------------------------------------------------------------------------------------------------------
NOTES:
-------------------------------------------------------------------------------------------------------------------------*/

import SwiftUI

public extension HStack {
    /// Places the group at the leading edge, center, or trailing edge of the available width.
    /// Use `alignment` for the vertical alignment of the individual views.
    init<Views: View>(
        alignment: VerticalAlignment = .center,
        horizontalAlignment: HorizontalAlignment,
        spacing: CGFloat? = nil,
        @ViewBuilder content: () -> Views
    ) where Content == TupleView<(Spacer?, Views, Spacer?)> {
        self.init(alignment: alignment, spacing: spacing) {
            if horizontalAlignment != .leading { Spacer(minLength: 0) }
            content()
            if horizontalAlignment != .trailing { Spacer(minLength: 0) }
        }
    }
}
