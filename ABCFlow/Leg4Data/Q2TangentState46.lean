/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State46
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box46 : Fin 2 → JetChecker.Box := ![![⟨(-142222251 : ℚ) / 1152921504606846976, (35555567 : ℚ) / 288230376151711744⟩, ⟨(-14107091 : ℚ) / 576460752303423488, (28214177 : ℚ) / 1152921504606846976⟩, ⟨(-22356589 : ℚ) / 1152921504606846976, (5589147 : ℚ) / 288230376151711744⟩], ![⟨(-18031701859 : ℚ) / 1152921504606846976, (9015850949 : ℚ) / 576460752303423488⟩, ⟨(-1405123293 : ℚ) / 1152921504606846976, (175640411 : ℚ) / 144115188075855872⟩, ⟨(-83798439 : ℚ) / 144115188075855872, (83798439 : ℚ) / 144115188075855872⟩]]

def state46 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state46, box46⟩

end ABCFlow.Leg4Tangent.Q2
