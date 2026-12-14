/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State77
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box77 : Fin 2 → JetChecker.Box := ![![⟨(-45662392499 : ℚ) / 1152921504606846976, (22831195721 : ℚ) / 576460752303423488⟩, ⟨(-37868832131 : ℚ) / 1152921504606846976, (18934416059 : ℚ) / 576460752303423488⟩, ⟨(-41313758567 : ℚ) / 1152921504606846976, (41313758561 : ℚ) / 1152921504606846976⟩], ![⟨(-210908847841 : ℚ) / 576460752303423488, (26363606023 : ℚ) / 72057594037927936⟩, ⟨(-38974781949 : ℚ) / 144115188075855872, (311798255595 : ℚ) / 1152921504606846976⟩, ⟨(-338306848427 : ℚ) / 1152921504606846976, (338306848425 : ℚ) / 1152921504606846976⟩]]

def state77 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state77, box77⟩

end ABCFlow.Leg4Tangent.Q3
