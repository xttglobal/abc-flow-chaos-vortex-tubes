/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State43
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box43 : Fin 2 → JetChecker.Box := ![![⟨(-40018473 : ℚ) / 288230376151711744, (160073891 : ℚ) / 1152921504606846976⟩, ⟨(-67385569 : ℚ) / 1152921504606846976, (67385559 : ℚ) / 1152921504606846976⟩, ⟨(-85285311 : ℚ) / 1152921504606846976, (42642655 : ℚ) / 576460752303423488⟩], ![⟨(-4713483507 : ℚ) / 1152921504606846976, (589185435 : ℚ) / 144115188075855872⟩, ⟨(-2017978697 : ℚ) / 1152921504606846976, (2017978729 : ℚ) / 1152921504606846976⟩, ⟨(-661506899 : ℚ) / 288230376151711744, (1323013799 : ℚ) / 576460752303423488⟩]]

def state43 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state43, box43⟩

end ABCFlow.Leg6Tangent.Q1
