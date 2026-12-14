/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State86
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box86 : Fin 2 → JetChecker.Box := ![![⟨(-140302078001 : ℚ) / 576460752303423488, (280604154893 : ℚ) / 1152921504606846976⟩, ⟨(-43792318399 : ℚ) / 576460752303423488, (43792318401 : ℚ) / 576460752303423488⟩, ⟨(-64118555495 : ℚ) / 1152921504606846976, (64118555489 : ℚ) / 1152921504606846976⟩], ![⟨(-265177583059 : ℚ) / 144115188075855872, (2121420664071 : ℚ) / 1152921504606846976⟩, ⟨(-633560188807 : ℚ) / 1152921504606846976, (633560188817 : ℚ) / 1152921504606846976⟩, ⟨(-231683745829 : ℚ) / 576460752303423488, (231683745823 : ℚ) / 576460752303423488⟩]]

def state86 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state86, box86⟩

end ABCFlow.Leg8Tangent.Q2
