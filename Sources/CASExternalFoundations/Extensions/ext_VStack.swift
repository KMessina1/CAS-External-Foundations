/*-------------------------------------------------------------------------------------------------------------------------
     File: ext_VStack.swift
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

public extension VStack {
    /// Places the group at the top, center, or bottom of the available height.
    /// Use `alignment` for the horizontal alignment of the individual views.
    init<Views: View>(
        alignment: HorizontalAlignment = .center,
        verticalAlignment: VerticalAlignment,
        spacing: CGFloat? = nil,
        @ViewBuilder content: () -> Views
    ) where Content == TupleView<(Spacer?, Views, Spacer?)> {
        self.init(alignment: alignment, spacing: spacing) {
            if verticalAlignment != .top { Spacer(minLength: 0) }
            content()
            if verticalAlignment != .bottom { Spacer(minLength: 0) }
        }
    }
}
