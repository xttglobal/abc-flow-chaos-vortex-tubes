/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State175
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box175 : Fin 2 → JetChecker.Box := ![![⟨(-276168920393 : ℚ) / 144115188075855872, (1104675681133 : ℚ) / 576460752303423488⟩, ⟨(-1971742229983 : ℚ) / 1152921504606846976, (985871114991 : ℚ) / 576460752303423488⟩, ⟨(-288687926017 : ℚ) / 144115188075855872, (577375852041 : ℚ) / 288230376151711744⟩], ![⟨(-7892787741383 : ℚ) / 576460752303423488, (7892787741283 : ℚ) / 576460752303423488⟩, ⟨(-2530526814155 : ℚ) / 288230376151711744, (10122107256609 : ℚ) / 1152921504606846976⟩, ⟨(-11388707905999 : ℚ) / 1152921504606846976, (11388707905993 : ℚ) / 1152921504606846976⟩]]

def state175 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state175, box175⟩

end ABCFlow.Leg6Tangent.Q3
