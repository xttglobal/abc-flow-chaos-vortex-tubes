/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State107
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box107 : Fin 2 → JetChecker.Box := ![![⟨(-293463813263 : ℚ) / 576460752303423488, (586927629469 : ℚ) / 1152921504606846976⟩, ⟨(-194683152235 : ℚ) / 576460752303423488, (389366304469 : ℚ) / 1152921504606846976⟩, ⟨(-206821724401 : ℚ) / 1152921504606846976, (206821724401 : ℚ) / 1152921504606846976⟩], ![⟨(-69696778945 : ℚ) / 18014398509481984, (2230296927803 : ℚ) / 576460752303423488⟩, ⟨(-2566845672139 : ℚ) / 1152921504606846976, (1283422836051 : ℚ) / 576460752303423488⟩, ⟨(-1287962549321 : ℚ) / 1152921504606846976, (321990637335 : ℚ) / 288230376151711744⟩]]

def state107 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state107, box107⟩

end ABCFlow.Leg7Tangent.Q2
