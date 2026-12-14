/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State61
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box61 : Fin 2 → JetChecker.Box := ![![⟨(-273821509 : ℚ) / 144115188075855872, (2190571975 : ℚ) / 1152921504606846976⟩, ⟨(-48587539 : ℚ) / 576460752303423488, (97175079 : ℚ) / 1152921504606846976⟩, ⟨(-23845487 : ℚ) / 288230376151711744, (95381943 : ℚ) / 1152921504606846976⟩], ![⟨(-32788507755 : ℚ) / 576460752303423488, (65577015391 : ℚ) / 1152921504606846976⟩, ⟨(-299469871 : ℚ) / 144115188075855872, (1197879481 : ℚ) / 576460752303423488⟩, ⟨(-2356545583 : ℚ) / 1152921504606846976, (2356545579 : ℚ) / 1152921504606846976⟩]]

def state61 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state61, box61⟩

end ABCFlow.Leg6Tangent.Q0
