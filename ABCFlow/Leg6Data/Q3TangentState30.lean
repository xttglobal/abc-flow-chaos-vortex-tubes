/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State30
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box30 : Fin 2 → JetChecker.Box := ![![⟨(-31889437 : ℚ) / 1152921504606846976, (7972367 : ℚ) / 288230376151711744⟩, ⟨(-20578785 : ℚ) / 1152921504606846976, (10289401 : ℚ) / 576460752303423488⟩, ⟨(-17598043 : ℚ) / 1152921504606846976, (8799021 : ℚ) / 576460752303423488⟩], ![⟨(-659630369 : ℚ) / 1152921504606846976, (329815187 : ℚ) / 576460752303423488⟩, ⟨(-121677537 : ℚ) / 288230376151711744, (486710149 : ℚ) / 1152921504606846976⟩, ⟨(-112207479 : ℚ) / 288230376151711744, (448829919 : ℚ) / 1152921504606846976⟩]]

def state30 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state30, box30⟩

end ABCFlow.Leg6Tangent.Q3
