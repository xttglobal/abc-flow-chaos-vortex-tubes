/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State107
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box107 : Fin 2 → JetChecker.Box := ![![⟨(-152601415221 : ℚ) / 576460752303423488, (305202831619 : ℚ) / 1152921504606846976⟩, ⟨(-215226053173 : ℚ) / 1152921504606846976, (215226053173 : ℚ) / 1152921504606846976⟩, ⟨(-34688496409 : ℚ) / 288230376151711744, (138753985643 : ℚ) / 1152921504606846976⟩], ![⟨(-1359041173981 : ℚ) / 576460752303423488, (2718082349181 : ℚ) / 1152921504606846976⟩, ⟨(-1658636739457 : ℚ) / 1152921504606846976, (414659184863 : ℚ) / 288230376151711744⟩, ⟨(-504966709537 : ℚ) / 576460752303423488, (504966709539 : ℚ) / 576460752303423488⟩]]

def state107 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state107, box107⟩

end ABCFlow.Leg3Tangent.Q1
