/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State68
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box68 : Fin 2 → JetChecker.Box := ![![⟨(-2979656273 : ℚ) / 1152921504606846976, (1489828079 : ℚ) / 576460752303423488⟩, ⟨(-379163973 : ℚ) / 1152921504606846976, (189581987 : ℚ) / 576460752303423488⟩, ⟨(-222965977 : ℚ) / 576460752303423488, (55741493 : ℚ) / 144115188075855872⟩], ![⟨(-84649034039 : ℚ) / 1152921504606846976, (42324516947 : ℚ) / 576460752303423488⟩, ⟨(-25146931 : ℚ) / 4503599627370496, (6437614331 : ℚ) / 1152921504606846976⟩, ⟨(-947874951 : ℚ) / 144115188075855872, (7582999605 : ℚ) / 1152921504606846976⟩]]

def state68 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state68, box68⟩

end ABCFlow.Leg6Tangent.Q0
