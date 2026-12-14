/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State110
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box110 : Fin 2 → JetChecker.Box := ![![⟨(-376679484779 : ℚ) / 1152921504606846976, (376679487061 : ℚ) / 1152921504606846976⟩, ⟨(-150293923537 : ℚ) / 576460752303423488, (300587847081 : ℚ) / 1152921504606846976⟩, ⟨(-239252639495 : ℚ) / 1152921504606846976, (239252639501 : ℚ) / 1152921504606846976⟩], ![⟨(-188940236913 : ℚ) / 72057594037927936, (188940236733 : ℚ) / 72057594037927936⟩, ⟨(-2089205584645 : ℚ) / 1152921504606846976, (522301396159 : ℚ) / 288230376151711744⟩, ⟨(-1573809324107 : ℚ) / 1152921504606846976, (393452331027 : ℚ) / 288230376151711744⟩]]

def state110 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state110, box110⟩

end ABCFlow.Leg4Tangent.Q1
