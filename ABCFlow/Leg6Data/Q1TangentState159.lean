/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State159
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box159 : Fin 2 → JetChecker.Box := ![![⟨(-4271293965237 : ℚ) / 1152921504606846976, (4271293974735 : ℚ) / 1152921504606846976⟩, ⟨(-201638464599 : ℚ) / 576460752303423488, (100819232313 : ℚ) / 288230376151711744⟩, ⟨(-130328306541 : ℚ) / 576460752303423488, (260656613089 : ℚ) / 1152921504606846976⟩], ![⟨(-21667594941085 : ℚ) / 576460752303423488, (43335189872333 : ℚ) / 1152921504606846976⟩, ⟨(-1174307698197 : ℚ) / 576460752303423488, (2348615396361 : ℚ) / 1152921504606846976⟩, ⟨(-1408435156961 : ℚ) / 1152921504606846976, (704217578479 : ℚ) / 576460752303423488⟩]]

def state159 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state159, box159⟩

end ABCFlow.Leg6Tangent.Q1
