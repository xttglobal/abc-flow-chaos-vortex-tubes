/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State67
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box67 : Fin 2 → JetChecker.Box := ![![⟨(-3110791411 : ℚ) / 288230376151711744, (6221582011 : ℚ) / 576460752303423488⟩, ⟨(-13099459227 : ℚ) / 1152921504606846976, (3274864805 : ℚ) / 288230376151711744⟩, ⟨(-11139563201 : ℚ) / 1152921504606846976, (2784890801 : ℚ) / 288230376151711744⟩], ![⟨(-230564916417 : ℚ) / 1152921504606846976, (230564915673 : ℚ) / 1152921504606846976⟩, ⟨(-55373880451 : ℚ) / 576460752303423488, (110747760899 : ℚ) / 1152921504606846976⟩, ⟨(-11718014561 : ℚ) / 144115188075855872, (46872058241 : ℚ) / 576460752303423488⟩]]

def state67 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state67, box67⟩

end ABCFlow.Leg4Tangent.Q0
