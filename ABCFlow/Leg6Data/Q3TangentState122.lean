/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State122
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box122 : Fin 2 → JetChecker.Box := ![![⟨(-788539014341 : ℚ) / 1152921504606846976, (394269506133 : ℚ) / 576460752303423488⟩, ⟨(-59738397 : ℚ) / 2251799813685248, (7646514815 : ℚ) / 288230376151711744⟩, ⟨(-19295638137 : ℚ) / 1152921504606846976, (2411954767 : ℚ) / 144115188075855872⟩], ![⟨(-12576580499785 : ℚ) / 1152921504606846976, (6288290249619 : ℚ) / 576460752303423488⟩, ⟨(-82859146937 : ℚ) / 288230376151711744, (331436587727 : ℚ) / 1152921504606846976⟩, ⟨(-127176327699 : ℚ) / 1152921504606846976, (127176327697 : ℚ) / 1152921504606846976⟩]]

def state122 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state122, box122⟩

end ABCFlow.Leg6Tangent.Q3
