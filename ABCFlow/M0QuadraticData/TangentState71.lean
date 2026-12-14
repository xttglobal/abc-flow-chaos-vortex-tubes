/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State71
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box71 : Fin 2 → JetChecker.Box := ![![⟨(-109503013687 : ℚ) / 1152921504606846976, (109503012653 : ℚ) / 1152921504606846976⟩, ⟨(-14208417065 : ℚ) / 144115188075855872, (113667336515 : ℚ) / 1152921504606846976⟩, ⟨(-6483209049 : ℚ) / 72057594037927936, (103731344789 : ℚ) / 1152921504606846976⟩], ![⟨(-2548137301487 : ℚ) / 1152921504606846976, (79629290619 : ℚ) / 36028797018963968⟩, ⟨(-965516811685 : ℚ) / 1152921504606846976, (965516811683 : ℚ) / 1152921504606846976⟩, ⟨(-870922448713 : ℚ) / 1152921504606846976, (870922448707 : ℚ) / 1152921504606846976⟩]]

def state71 : QuadraticTangentState := ⟨M0QuadraticTrace.state71, box71⟩

end ABCFlow.M0QuadraticTangentTrace
