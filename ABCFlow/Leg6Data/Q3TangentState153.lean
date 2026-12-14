/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State153
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box153 : Fin 2 → JetChecker.Box := ![![⟨(-818283137303 : ℚ) / 288230376151711744, (818283136495 : ℚ) / 288230376151711744⟩, ⟨(-303203484865 : ℚ) / 1152921504606846976, (151601742435 : ℚ) / 576460752303423488⟩, ⟨(-75666146371 : ℚ) / 576460752303423488, (37833073187 : ℚ) / 288230376151711744⟩], ![⟨(-16906218825699 : ℚ) / 576460752303423488, (33812437650677 : ℚ) / 1152921504606846976⟩, ⟨(-240264853379 : ℚ) / 144115188075855872, (961059413509 : ℚ) / 576460752303423488⟩, ⟨(-910173830883 : ℚ) / 1152921504606846976, (910173830881 : ℚ) / 1152921504606846976⟩]]

def state153 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state153, box153⟩

end ABCFlow.Leg6Tangent.Q3
