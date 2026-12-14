/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State24
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box24 : Fin 2 → JetChecker.Box := ![![⟨(-2093401 : ℚ) / 288230376151711744, (8373593 : ℚ) / 1152921504606846976⟩, ⟨(-5678829 : ℚ) / 1152921504606846976, (1419705 : ℚ) / 288230376151711744⟩, ⟨(-673823 : ℚ) / 288230376151711744, (2695293 : ℚ) / 1152921504606846976⟩], ![⟨(-59555933 : ℚ) / 576460752303423488, (119111879 : ℚ) / 1152921504606846976⟩, ⟨(-41014035 : ℚ) / 576460752303423488, (20507025 : ℚ) / 288230376151711744⟩, ⟨(-45418437 : ℚ) / 1152921504606846976, (45418437 : ℚ) / 1152921504606846976⟩]]

def state24 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state24, box24⟩

end ABCFlow.Leg6Tangent.Q1
