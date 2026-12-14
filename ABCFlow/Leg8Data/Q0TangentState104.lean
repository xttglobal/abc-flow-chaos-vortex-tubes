/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State104
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box104 : Fin 2 → JetChecker.Box := ![![⟨(-278666841649 : ℚ) / 576460752303423488, (69666710313 : ℚ) / 144115188075855872⟩, ⟨(-66526754967 : ℚ) / 288230376151711744, (133053509939 : ℚ) / 576460752303423488⟩, ⟨(-118790515903 : ℚ) / 1152921504606846976, (29697628975 : ℚ) / 288230376151711744⟩], ![⟨(-4054002912399 : ℚ) / 1152921504606846976, (1013500729177 : ℚ) / 288230376151711744⟩, ⟨(-835080888537 : ℚ) / 576460752303423488, (835080888537 : ℚ) / 576460752303423488⟩, ⟨(-175821127513 : ℚ) / 288230376151711744, (351642255027 : ℚ) / 576460752303423488⟩]]

def state104 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state104, box104⟩

end ABCFlow.Leg8Tangent.Q0
