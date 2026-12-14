/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State149
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box149 : Fin 2 → JetChecker.Box := ![![⟨(-512134911175 : ℚ) / 288230376151711744, (1024269824773 : ℚ) / 576460752303423488⟩, ⟨(-282349611887 : ℚ) / 1152921504606846976, (35293701495 : ℚ) / 144115188075855872⟩, ⟨(-136843599657 : ℚ) / 1152921504606846976, (68421799833 : ℚ) / 576460752303423488⟩], ![⟨(-10708551541373 : ℚ) / 576460752303423488, (21417103077723 : ℚ) / 1152921504606846976⟩, ⟨(-1828582417257 : ℚ) / 1152921504606846976, (1828582417209 : ℚ) / 1152921504606846976⟩, ⟨(-849507678751 : ℚ) / 1152921504606846976, (849507678745 : ℚ) / 1152921504606846976⟩]]

def state149 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state149, box149⟩

end ABCFlow.Leg6Tangent.Q1
