"""Exercise an isolated extra row without adding any Lean declaration to the project."""
import json
from export_register import ROOT, DATA, baseline, extensions, inputs, reports, require


def reject(fn, *args):
    try:
        fn(*args)
    except ValueError:
        return
    raise ValueError("Invalid extension passed")


def main():
    active, sources, links, imports, audit = inputs()
    prior = extensions(active, sources, links, imports, audit)
    # Add a synthetic pending record only to copies of the inputs. Never persist it.
    name = "CMBLean.fixture_for_register"
    require(name not in active, "Fixture name in use")
    module = "CMBLean.FiniteVelocity"
    sha = json.loads((DATA / "sources.json").read_bytes())["editions"]["1.2.5"]["members"]
    row = dict.fromkeys(next(iter(active.values())), "fixture")
    row.update(theorem_name=name, module=module, paper_version="v1.2.5-arxiv",
               paper_sha256=sha["FrameCovariantCMBR-v1.tex"], paper_label="eq:thomson-high",
               equation_number="40", claim_id="C1", proof_status="Pending pinned Lean build")
    trial = {**active, name: row}
    src = {**sources, name: module}
    new = links + [dict(declaration=name, group="T21", claim="C1")]
    loaded = imports | {module}
    printed = audit + f"\n#print {name}\n#print axioms {name}\n"
    args = (src, new, loaded, printed)
    require(extensions(trial, *args) == prior, "Original subset changed")
    first = next(iter(prior))
    reject(extensions, {n: r for n, r in trial.items() if n != first}, *args)
    reject(extensions, active, *args)
    reject(extensions, trial, src, links, loaded, printed)
    reject(extensions, trial, src, new, loaded - {module}, printed)
    reject(extensions, trial, src, new, loaded, audit)
    reject(extensions, trial, src, new, loaded, printed + f"#print {name}\n")
    reject(extensions, trial, src, links + [dict(new[-1], group="T24")], loaded, printed)
    reject(extensions, trial, src, links + [dict(new[-1], claim="C10")], loaded, printed)
    for key, value in (("paper_version", "v1.1.6-arxiv"), ("paper_label", "eq:sd-order"),
                       ("equation_number", "41"), ("paper_sha256", "0"*64)):
        reject(extensions, {**trial, name: dict(row, **{key: value})}, *args)
    types, ax = baseline()
    folder = ROOT / "evidence/finite-velocity"
    verified = json.loads((folder / "verification.json").read_bytes())
    fresh = json.loads((folder / "exported-types.json").read_bytes())
    fresh_ax = json.loads((folder / "axioms.json").read_bytes())
    require(len(fresh) == 5 and fresh.keys() == fresh_ax.keys() == set(verified["new_exports"])
            and not fresh.keys() & prior.keys() and fresh.keys() <= active.keys(),
            "Missing or altered finite-velocity evidence")
    require(all(active[n]["module"] == "CMBLean.FiniteVelocity"
                and active[n]["build_log"] == verified["run_url"]
                and active[n]["paper_label"] == "eq:thomson-high"
                and active[n]["equation_number"] == "40"
                and active[n]["claim_id"] == "C1"
                and active[n]["proof_status"].startswith("LEAN BUILD PASS")
                and active[n]["axiom_report"] == "evidence/finite-velocity/axioms.json"
                for n in fresh), "Finite-velocity records disagree with the inspected build")
    types.update(fresh)
    ax.update(fresh_ax)
    folder = ROOT / "evidence/low-velocity"
    reviewed = json.loads((folder / "verification.json").read_bytes())
    low = json.loads((folder / "exported-types.json").read_bytes())
    low_ax = json.loads((folder / "axioms.json").read_bytes())
    require(len(low) == 7 and low.keys() == low_ax.keys() == set(reviewed["new_exports"])
            and not low.keys() & types.keys() and low.keys() <= active.keys()
            and reviewed["group_status"] == "CERTIFIED"
            and set(reviewed["group_exports"]) == fresh.keys() | low.keys(),
            "Missing or altered low-velocity evidence")
    for n in low:
        both = n in ("CMBLean.velocity_dipole_shift", "CMBLean.velocity_quadrupole_weights")
        r = active[n]
        require(r["module"] == "CMBLean.LowVelocity" and r["build_log"] == reviewed["run_url"]
                and r["paper_label"] == ("eq:relabel eq:thread-pstf" if both else "eq:relabel")
                and r["equation_number"] == ("64; I10" if both else "64")
                and r["claim_id"] == "C2" and r["proof_status"].startswith("LEAN BUILD PASS")
                and r["axiom_report"] == "evidence/low-velocity/axioms.json"
                and dict(declaration=n, group="T21", claim="C2") in links,
                "Low-velocity record disagrees with the inspected build " + n)
    types.update(low)
    ax.update(low_ax)
    folder = ROOT / "evidence/sky-tails"
    record = json.loads((folder / "verification.json").read_bytes())
    sky = json.loads((folder / "exported-types.json").read_bytes())
    sky_ax = json.loads((folder / "axioms.json").read_bytes())
    require(len(sky) == 5 and sky.keys() == sky_ax.keys() == set(record["new_exports"])
            and not sky.keys() & types.keys() and sky.keys() <= active.keys()
            and record["group_status"] == "PARTIAL" and record["group"] == "T22"
            and record["previous_types_preserved"] == len(types),
            "Missing or altered sky-tail evidence")
    for n in sky:
        r = active[n]
        require(r["module"] == "CMBLean.SkyTails" and r["build_log"] == record["run_url"]
                and r["paper_label"] == "eq:hierarchy-exact" and r["equation_number"] == "16"
                and r["claim_id"] == "C1" and r["proof_status"].startswith("LEAN BUILD PASS")
                and r["axiom_report"] == "evidence/sky-tails/axioms.json"
                and dict(declaration=n, group="T22", claim="C1") in links,
                "Sky-tail record disagrees with the inspected build " + n)
    types.update(sky)
    ax.update(sky_ax)
    folder = ROOT / "evidence/brightness-mean"
    record = json.loads((folder / "verification.json").read_bytes())
    mean = json.loads((folder / "exported-types.json").read_bytes())
    mean_ax = json.loads((folder / "axioms.json").read_bytes())
    require(len(mean) == 12 and mean.keys() == mean_ax.keys() == set(record["new_exports"])
            and not mean.keys() & types.keys() and mean.keys() <= active.keys()
            and record["group_status"] == "PARTIAL" and record["group"] == "T22"
            and record["previous_types_preserved"] == len(types),
            "Missing or altered brightness evidence")
    for n in mean:
        r = active[n]
        anchor = ("eq:taupi", "15")
        if n in ("CMBLean.brightness_log_rate", "CMBLean.brightness_streaming_mean",
                 "CMBLean.brightness_mean_rate"):
            anchor = ("eq:master", "36")
        if n == "CMBLean.brightness_mean_subtraction":
            anchor = ("eq:B", "37")
        require(r["module"] == "CMBLean.BrightnessMean" and r["build_log"] == record["run_url"]
                and (r["paper_label"], r["equation_number"]) == anchor
                and r["claim_id"] == "C1" and r["proof_status"].startswith("LEAN BUILD PASS")
                and r["axiom_report"] == "evidence/brightness-mean/axioms.json"
                and dict(declaration=n, group="T22", claim="C1") in links,
                "Brightness record disagrees with the inspected build " + n)
    types.update(mean)
    ax.update(mean_ax)
    folder = ROOT / "evidence/thomson-gain"
    record = json.loads((folder / "verification.json").read_bytes())
    gain = json.loads((folder / "exported-types.json").read_bytes())
    gain_ax = json.loads((folder / "axioms.json").read_bytes())
    require(len(gain) == 13 and gain.keys() == gain_ax.keys() == set(record["new_exports"])
            and not gain.keys() & types.keys() and gain.keys() <= active.keys()
            and record["group_status"] == "PARTIAL" and record["group"] == "T22"
            and record["previous_types_preserved"] == len(types),
            "Missing or altered Thomson evidence")
    for n in gain:
        r = active[n]
        require(r["module"] == "CMBLean.ThomsonGain" and r["build_log"] == record["run_url"]
                and (r["paper_label"], r["equation_number"]) == ("eq:linear-thomson", "38")
                and r["claim_id"] == "C1" and r["proof_status"].startswith("LEAN BUILD PASS")
                and r["axiom_report"] == "evidence/thomson-gain/axioms.json"
                and dict(declaration=n, group="T22", claim="C1") in links,
                "Thomson record disagrees with the inspected build " + n)
    types.update(gain)
    ax.update(gain_ax)
    folder = ROOT / "evidence/density-source"
    record = json.loads((folder / "verification.json").read_bytes())
    density = json.loads((folder / "exported-types.json").read_bytes())
    density_ax = json.loads((folder / "axioms.json").read_bytes())
    require(len(density) == 10 and density.keys() == density_ax.keys() == set(record["new_exports"])
            and not density.keys() & types.keys() and density.keys() <= active.keys()
            and record["group_status"] == "PARTIAL" and record["group"] == "T22"
            and record["previous_types_preserved"] == len(types),
            "Missing or altered density evidence")
    for n in density:
        r = active[n]
        order = n in ("CMBLean.density_quadratic_bound", "CMBLean.density_retained_error")
        anchor = ("eq:master", "36") if order else ("eq:linear-thomson", "38")
        require(r["module"] == "CMBLean.DensitySource" and r["build_log"] == record["run_url"]
                and (r["paper_label"], r["equation_number"]) == anchor
                and r["claim_id"] == "C1" and r["proof_status"].startswith("LEAN BUILD PASS")
                and r["axiom_report"] == "evidence/density-source/axioms.json"
                and dict(declaration=n, group="T22", claim="C1") in links,
                "Density record disagrees with the inspected build " + n)
    types.update(density)
    ax.update(density_ax)
    folder = ROOT / "evidence/collision-ranks"
    record = json.loads((folder / "verification.json").read_bytes())
    ranks = json.loads((folder / "exported-types.json").read_bytes())
    ranks_ax = json.loads((folder / "axioms.json").read_bytes())
    require(len(ranks) == 9 and ranks.keys() == ranks_ax.keys() == set(record["new_exports"])
            and not ranks.keys() & types.keys() and ranks.keys() <= active.keys()
            and record["group_status"] == "CERTIFIED" and record["group"] == "T22"
            and record["previous_types_preserved"] == len(types),
            "Missing or altered ranks evidence")
    for n in ranks:
        r = active[n]
        intensity = n in ("CMBLean.collision_boost_split", "CMBLean.collision_boost_error",
                          "CMBLean.collision_projection_error", "CMBLean.collision_low_test",
                          "CMBLean.collision_rank_projection")
        anchor = ("eq:hierarchy-exact", "16") if intensity else ("eq:thomson-high", "40")
        require(r["module"] == "CMBLean.CollisionRanks" and r["build_log"] == record["run_url"]
                and (r["paper_label"], r["equation_number"]) == anchor
                and r["claim_id"] == "C1" and r["proof_status"].startswith("LEAN BUILD PASS")
                and r["axiom_report"] == "evidence/collision-ranks/axioms.json"
                and dict(declaration=n, group="T22", claim="C1") in links,
                "Collision record disagrees with the inspected build " + n)
    types.update(ranks)
    ax.update(ranks_ax)
    folder = ROOT / "evidence/time-energy"
    record = json.loads((folder / "verification.json").read_bytes())
    background = json.loads((folder / "exported-types.json").read_bytes())
    background_ax = json.loads((folder / "axioms.json").read_bytes())
    require(len(background) == 9 and background.keys() == background_ax.keys() == set(record["new_exports"])
            and not background.keys() & types.keys() and background.keys() <= active.keys()
            and record["group_status"] == "PARTIAL" and record["group"] == "T23"
            and record["previous_types_preserved"] == len(types),
            "Missing or altered background evidence")
    for n in background:
        r = active[n]
        table = n in ("CMBLean.time_energy_fractional", "CMBLean.time_energy_separation")
        anchor = ("app:enumeration tab:enumeration", "G; IV") if table else ("app:enumeration", "G")
        require(r["module"] == "CMBLean.TimeEnergy" and r["build_log"] == record["run_url"]
                and (r["paper_label"], r["equation_number"]) == anchor
                and r["claim_id"] == "C5" and r["proof_status"].startswith("LEAN BUILD PASS")
                and r["axiom_report"] == "evidence/time-energy/axioms.json"
                and dict(declaration=n, group="T23", claim="C5") in links,
                "Time and energy record disagrees with the inspected build " + n)
    types.update(background)
    ax.update(background_ax)
    folder = ROOT / "evidence/observation-bounds"
    record = json.loads((folder / "verification.json").read_bytes())
    bounds = json.loads((folder / "exported-types.json").read_bytes())
    bounds_ax = json.loads((folder / "axioms.json").read_bytes())
    require(len(bounds) == 14 and bounds.keys() == bounds_ax.keys() == set(record["new_exports"])
            and not bounds.keys() & types.keys() and bounds.keys() <= active.keys()
            and record["group_status"] == "CERTIFIED" and record["group"] == "T23"
            and record["previous_types_preserved"] == len(types),
            "Missing or altered bounds evidence")
    for n in bounds:
        r = active[n]
        table = n not in ("CMBLean.observation_receiver_total", "CMBLean.observation_tilt_bound")
        anchor = ("app:enumeration tab:enumeration", "G; IV") if table else ("app:enumeration", "G")
        require(r["module"] == "CMBLean.ObservationBounds" and r["build_log"] == record["run_url"]
                and (r["paper_label"], r["equation_number"]) == anchor
                and r["claim_id"] == "C5" and r["proof_status"].startswith("LEAN BUILD PASS")
                and r["axiom_report"] == "evidence/observation-bounds/axioms.json"
                and dict(declaration=n, group="T23", claim="C5") in links,
                "Observation record disagrees with the inspected build " + n)
    types.update(bounds)
    ax.update(bounds_ax)
    folder = ROOT / "evidence/observer-kernel"
    record = json.loads((folder / "verification.json").read_bytes())
    kernel = json.loads((folder / "exported-types.json").read_bytes())
    kernel_ax = json.loads((folder / "axioms.json").read_bytes())
    require(len(kernel) == 15 and kernel.keys() == kernel_ax.keys() == set(record["new_exports"])
            and not kernel.keys() & types.keys() and kernel.keys() <= active.keys()
            and record["group_status"] == "PARTIAL" and record["group"] == "T24"
            and record["previous_types_preserved"] == len(types),
            "Missing or altered kernel evidence")
    for n in kernel:
        r = active[n]
        if n in {"CMBLean.observer_foreground", "CMBLean.observer_endpoints",
                 "CMBLean.observer_positive_iff", "CMBLean.observer_unit_bound"}:
            anchor = ("eq:sd-efficiency", "H2")
        elif n in {"CMBLean.observer_constant_diverges", "CMBLean.observer_reference_zero",
                   "CMBLean.observer_offset"}:
            anchor = ("eq:sd-potential", "H1")
        else:
            anchor = ("eq:sd-potential eq:sd-efficiency", "H1; H2")
        require(r["module"] == "CMBLean.ObserverKernel" and r["build_log"] == record["run_url"]
                and (r["paper_label"], r["equation_number"]) == anchor
                and r["claim_id"] == "C10" and r["proof_status"].startswith("LEAN BUILD PASS")
                and r["axiom_report"] == "evidence/observer-kernel/axioms.json"
                and dict(declaration=n, group="T24", claim="C10") in links,
                "Observer record disagrees with the inspected build " + n)
    types.update(kernel)
    ax.update(kernel_ax)
    folder = ROOT / "evidence/foreground-weights"
    record = json.loads((folder / "verification.json").read_bytes())
    weights = json.loads((folder / "exported-types.json").read_bytes())
    weights_ax = json.loads((folder / "axioms.json").read_bytes())
    require(len(weights) == 17 and weights.keys() == weights_ax.keys() == set(record["new_exports"])
            and not weights.keys() & types.keys() and weights.keys() <= active.keys()
            and record["group_status"] == "PARTIAL" and record["group"] == "T24"
            and record["previous_types_preserved"] == len(types),
            "Missing or altered weights evidence")
    for n in weights:
        r = active[n]
        if n in {"CMBLean.foreground_square", "CMBLean.foreground_peak", "CMBLean.foreground_area",
                 "CMBLean.foreground_moment", "CMBLean.foreground_normalisation"}:
            anchor = ("eq:sd-efficiency", "H2")
        else:
            anchor = ("eq:sd-efficiency eq:sd-ratio", "H2; H3")
        require(r["module"] == "CMBLean.ForegroundWeights" and r["build_log"] == record["run_url"]
                and (r["paper_label"], r["equation_number"]) == anchor
                and r["claim_id"] == "C10" and r["proof_status"].startswith("LEAN BUILD PASS")
                and r["axiom_report"] == "evidence/foreground-weights/axioms.json"
                and dict(declaration=n, group="T24", claim="C10") in links,
                "Foreground record disagrees with the inspected build " + n)
    types.update(weights)
    ax.update(weights_ax)
    folder = ROOT / "evidence/potential-split"
    record = json.loads((folder / "verification.json").read_bytes())
    split = json.loads((folder / "exported-types.json").read_bytes())
    split_ax = json.loads((folder / "axioms.json").read_bytes())
    require(len(split) == 14 and split.keys() == split_ax.keys() == set(record["new_exports"])
            and not split.keys() & types.keys() and split.keys() <= active.keys()
            and record["group_status"] == "CERTIFIED" and record["group"] == "T24"
            and record["previous_types_preserved"] == len(types),
            "Missing or altered split evidence")
    for n in split:
        r = active[n]
        anchor = ("eq:sd-potential eq:sd-difference", "H1; H4")
        require(r["module"] == "CMBLean.PotentialSplit" and r["build_log"] == record["run_url"]
                and (r["paper_label"], r["equation_number"]) == anchor
                and r["claim_id"] == "C10" and r["proof_status"].startswith("LEAN BUILD PASS")
                and r["axiom_report"] == "evidence/potential-split/axioms.json"
                and dict(declaration=n, group="T24", claim="C10") in links,
                "Potential record disagrees with the inspected build " + n)
    types.update(split)
    ax.update(split_ax)
    folder = ROOT / "evidence/distributed-sky"
    record = json.loads((folder / "verification.json").read_bytes())
    sky = json.loads((folder / "exported-types.json").read_bytes())
    sky_ax = json.loads((folder / "axioms.json").read_bytes())
    require(len(sky) == 15 and sky.keys() == sky_ax.keys() == set(record["new_exports"])
            and not sky.keys() & types.keys() and sky.keys() <= active.keys()
            and record["group_status"] == "PARTIAL" and record["group"] == "T25"
            and record["previous_types_preserved"] == len(types),
            "Missing or altered sky evidence")
    for n in sky:
        r = active[n]
        anchor = ("eq:sd-order", "H5")
        require(r["module"] == "CMBLean.DistributedSky" and r["build_log"] == record["run_url"]
                and (r["paper_label"], r["equation_number"]) == anchor
                and r["claim_id"] == "C10" and r["proof_status"].startswith("LEAN BUILD PASS")
                and r["axiom_report"] == "evidence/distributed-sky/axioms.json"
                and dict(declaration=n, group="T25", claim="C10") in links,
                "Distributed sky record disagrees with the inspected build " + n)
    types.update(sky)
    ax.update(sky_ax)
    folder = ROOT / "evidence/coherent-power"
    record = json.loads((folder / "verification.json").read_bytes())
    power = json.loads((folder / "exported-types.json").read_bytes())
    power_ax = json.loads((folder / "axioms.json").read_bytes())
    require(len(power) == 21 and power.keys() == power_ax.keys() == set(record["new_exports"])
            and not power.keys() & types.keys() and power.keys() <= active.keys()
            and record["group_status"] == "CERTIFIED" and record["group"] == "T25"
            and record["previous_types_preserved"] == len(types),
            "Missing or altered power evidence")
    for n in power:
        r = active[n]
        anchor = ("eq:sd-order sec:quartic", "H5; VII")
        require(r["module"] == "CMBLean.CoherentPower" and r["build_log"] == record["run_url"]
                and (r["paper_label"], r["equation_number"]) == anchor
                and r["claim_id"] == "C10" and r["proof_status"].startswith("LEAN BUILD PASS")
                and r["axiom_report"] == "evidence/coherent-power/axioms.json"
                and dict(declaration=n, group="T25", claim="C10") in links,
                "Coherent power record disagrees with the inspected build " + n)
    types.update(power)
    ax.update(power_ax)
    folder = ROOT / "evidence/shell-charts"
    record = json.loads((folder / "verification.json").read_bytes())
    shell = json.loads((folder / "exported-types.json").read_bytes())
    shell_ax = json.loads((folder / "axioms.json").read_bytes())
    require(len(shell) == 15 and shell.keys() == shell_ax.keys() == set(record["new_exports"])
            and not shell.keys() & types.keys() and shell.keys() <= active.keys()
            and record["group_status"] == "PARTIAL" and record["group"] == "T26"
            and record["claim"] == "C9" and record["previous_types_preserved"] == len(types)
            and record["exports"] == len(types) + len(shell), "Missing or altered affine evidence")
    for n in shell:
        r = active[n]
        require(r["module"] == "CMBLean.ShellCharts" and r["build_log"] == record["run_url"]
                and (r["paper_label"], r["equation_number"]) == ("eq:thread-affine", "I1")
                and r["claim_id"] == "C9" and r["proof_status"].startswith("LEAN BUILD PASS")
                and r["axiom_report"] == "evidence/shell-charts/axioms.json"
                and dict(declaration=n, group="T26", claim="C9") in links,
                "Affine record disagrees with the inspected build " + n)
    types.update(shell)
    ax.update(shell_ax)
    folder = ROOT / "evidence/normalised-flow"
    record = json.loads((folder / "verification.json").read_bytes())
    flow = json.loads((folder / "exported-types.json").read_bytes())
    flow_ax = json.loads((folder / "axioms.json").read_bytes())
    require(len(flow) == 15 and flow.keys() == flow_ax.keys() == set(record["new_exports"])
            and not flow.keys() & types.keys() and flow.keys() <= active.keys()
            and record["group_status"] == "PARTIAL" and record["group"] == "T26"
            and record["claim"] == "C9" and record["previous_types_preserved"] == len(types)
            and record["exports"] == len(types) + len(flow), "Missing or altered normalised evidence")
    for n in flow:
        r = active[n]
        require(r["module"] == "CMBLean.NormalisedFlow" and r["build_log"] == record["run_url"]
                and (r["paper_label"], r["equation_number"]) == ("eq:thread-normalised", "I2")
                and r["claim_id"] == "C9" and r["proof_status"].startswith("LEAN BUILD PASS")
                and r["axiom_report"] == "evidence/normalised-flow/axioms.json"
                and dict(declaration=n, group="T26", claim="C9") in links,
                "Normalised record disagrees with the inspected build " + n)
    types.update(flow)
    ax.update(flow_ax)
    folder = ROOT / "evidence/incoming-sky"
    record = json.loads((folder / "verification.json").read_bytes())
    incoming = json.loads((folder / "exported-types.json").read_bytes())
    incoming_ax = json.loads((folder / "axioms.json").read_bytes())
    require(len(incoming) == 16 and incoming.keys() == incoming_ax.keys() == set(record["new_exports"])
            and not incoming.keys() & types.keys() and incoming.keys() <= active.keys()
            and record["group_status"] == "CERTIFIED" and record["group"] == "T26"
            and record["claim"] == "C9" and record["previous_types_preserved"] == len(types)
            and record["exports"] == len(types) + len(incoming), "Missing or altered incoming evidence")
    for n in incoming:
        r = active[n]
        require(r["module"] == "CMBLean.IncomingSky" and r["build_log"] == record["run_url"]
                and (r["paper_label"], r["equation_number"]) == ("eq:thread-affine eq:thread-normalised", "I1; I2")
                and r["claim_id"] == "C9" and r["proof_status"].startswith("LEAN BUILD PASS")
                and r["axiom_report"] == "evidence/incoming-sky/axioms.json"
                and dict(declaration=n, group="T26", claim="C9") in links,
                "Incoming record disagrees with the inspected build " + n)
    types.update(incoming)
    ax.update(incoming_ax)
    folder = ROOT / "evidence/spatial-slots"
    record = json.loads((folder / "verification.json").read_bytes())
    spatial = json.loads((folder / "exported-types.json").read_bytes())
    spatial_ax = json.loads((folder / "axioms.json").read_bytes())
    require(len(spatial) == 21 and spatial.keys() == spatial_ax.keys() == set(record["new_exports"])
            and not spatial.keys() & types.keys() and spatial.keys() <= active.keys()
            and record["group_status"] == "PARTIAL" and record["group"] == "T27"
            and record["claim"] == "C9" and record["previous_types_preserved"] == len(types)
            and record["exports"] == len(types) + len(spatial), "Missing or altered spatial evidence")
    refs = {
        "slot_orthogonality": ("sec:conv-kin eq:redshiftcoef", "II A; D4"),
        "slot_unit_rate": ("sec:conv-kin eq:redshiftcoef", "II A; D4"),
        "slot_corresponding": ("eq:thread-doppler-rate", "I3"),
    }
    for theorem in ("redshift", "energy", "normalised_ray", "normalised_contraction",
                    "measured_ray", "tilt"):
        refs["slot_" + theorem] = ("eq:dE eq:redshiftcoef", "17; D4")
    for n in spatial:
        r = active[n]
        expected = refs.get(n.removeprefix("CMBLean."), ("sec:conv-kin", "II A"))
        require(r["module"] == "CMBLean.SpatialSlots" and r["build_log"] == record["run_url"]
                and (r["paper_label"], r["equation_number"]) == expected
                and r["claim_id"] == "C9" and r["proof_status"].startswith("LEAN BUILD PASS")
                and r["axiom_report"] == "evidence/spatial-slots/axioms.json"
                and dict(declaration=n, group="T27", claim="C9") in links,
                "Spatial record disagrees with the inspected build " + n)
    types.update(spatial)
    ax.update(spatial_ax)
    folder = ROOT / "evidence/energy-ratio"
    record = json.loads((folder / "verification.json").read_bytes())
    ratio = json.loads((folder / "exported-types.json").read_bytes())
    ratio_ax = json.loads((folder / "axioms.json").read_bytes())
    require(len(ratio) == 18 and ratio.keys() == ratio_ax.keys() == set(record["new_exports"])
            and not ratio.keys() & types.keys() and ratio.keys() <= active.keys()
            and record["group_status"] == "PARTIAL" and record["group"] == "T27"
            and record["claim"] == "C9" and record["previous_types_preserved"] == len(types)
            and record["exports"] == len(types) + len(ratio), "Missing or altered ratio evidence")
    for n in ratio:
        r = active[n]
        require(r["module"] == "CMBLean.EnergyRatio" and r["build_log"] == record["run_url"]
                and (r["paper_label"], r["equation_number"]) == ("eq:thread-doppler-rate", "I3")
                and r["claim_id"] == "C9" and r["proof_status"].startswith("LEAN BUILD PASS")
                and r["axiom_report"] == "evidence/energy-ratio/axioms.json"
                and dict(declaration=n, group="T27", claim="C9") in links,
                "Ratio record disagrees with the inspected build " + n)
    types.update(ratio)
    ax.update(ratio_ax)
    folder = ROOT / "evidence/transport-moment"
    record = json.loads((folder / "verification.json").read_bytes())
    moment = json.loads((folder / "exported-types.json").read_bytes())
    moment_ax = json.loads((folder / "axioms.json").read_bytes())
    require(len(moment) == 14 and moment.keys() == moment_ax.keys() == set(record["new_exports"])
            and not moment.keys() & types.keys() and moment.keys() <= active.keys()
            and record["group_status"] == "CERTIFIED" and record["group"] == "T27"
            and record["claim"] == "C9" and record["previous_types_preserved"] == len(types)
            and record["exports"] == len(types) + len(moment), "Missing or altered moment evidence")
    for n in moment:
        r = active[n]
        require(r["module"] == "CMBLean.TransportMoment" and r["build_log"] == record["run_url"]
                and (r["paper_label"], r["equation_number"]) == ("eq:thread-bolometric", "I4")
                and r["claim_id"] == "C9" and r["proof_status"].startswith("LEAN BUILD PASS")
                and r["axiom_report"] == "evidence/transport-moment/axioms.json"
                and dict(declaration=n, group="T27", claim="C9") in links,
                "Moment record disagrees with the inspected build " + n)
    types.update(moment)
    ax.update(moment_ax)
    folder = ROOT / "evidence/tilt-derivative"
    record = json.loads((folder / "verification.json").read_bytes())
    tilt = json.loads((folder / "exported-types.json").read_bytes())
    tilt_ax = json.loads((folder / "axioms.json").read_bytes())
    require(len(tilt) == 16 and tilt.keys() == tilt_ax.keys() == set(record["new_exports"])
            and not tilt.keys() & types.keys() and tilt.keys() <= active.keys()
            and record["group_status"] == "PARTIAL" and record["group"] == "T28"
            and record["claim"] == "C9" and record["previous_types_preserved"] == len(types)
            and record["exports"] == len(types) + len(tilt), "Missing or altered tilt evidence")
    for n in tilt:
        r = active[n]
        require(r["module"] == "CMBLean.TiltDerivative" and r["build_log"] == record["run_url"]
                and (r["paper_label"], r["equation_number"]) == ("eq:thread-commutator", "I5")
                and r["claim_id"] == "C9" and r["proof_status"].startswith("LEAN BUILD PASS")
                and r["axiom_report"] == "evidence/tilt-derivative/axioms.json"
                and dict(declaration=n, group="T28", claim="C9") in links,
                "Tilt record disagrees with the inspected build " + n)
    types.update(tilt)
    ax.update(tilt_ax)
    folder = ROOT / "evidence/horizontal-lift"
    record = json.loads((folder / "verification.json").read_bytes())
    lift = json.loads((folder / "exported-types.json").read_bytes())
    lift_ax = json.loads((folder / "axioms.json").read_bytes())
    require(len(lift) == 16 and lift.keys() == lift_ax.keys() == set(record["new_exports"])
            and not lift.keys() & types.keys() and lift.keys() <= active.keys()
            and record["group_status"] == "PARTIAL" and record["group"] == "T28"
            and record["claim"] == "C9" and record["previous_types_preserved"] == len(types)
            and record["exports"] == len(types) + len(lift), "Missing or altered lift evidence")
    for n in lift:
        anchor = (("eq:thread-horizontal", "I7") if n.removeprefix("CMBLean.horizontal_")
                  in {"split", "action", "chart", "i7", "remainder"}
                  else ("eq:thread-horizontal-screen", "I6"))
        r = active[n]
        require(r["module"] == "CMBLean.HorizontalLift" and r["build_log"] == record["run_url"]
                and (r["paper_label"], r["equation_number"]) == anchor
                and r["claim_id"] == "C9" and r["proof_status"].startswith("LEAN BUILD PASS")
                and r["axiom_report"] == "evidence/horizontal-lift/axioms.json"
                and dict(declaration=n, group="T28", claim="C9") in links,
                "Horizontal lift record disagrees with the inspected build " + n)
    types.update(lift)
    ax.update(lift_ax)
    folder = ROOT / "evidence/lift-cancellation"
    record = json.loads((folder / "verification.json").read_bytes())
    cancel = json.loads((folder / "exported-types.json").read_bytes())
    cancel_ax = json.loads((folder / "axioms.json").read_bytes())
    require(len(cancel) == 20 and cancel.keys() == cancel_ax.keys() == set(record["new_exports"])
            and not cancel.keys() & types.keys() and cancel.keys() <= active.keys()
            and record["group_status"] == "PARTIAL" and record["group"] == "T28"
            and record["claim"] == "C9" and record["previous_types_preserved"] == len(types)
            and record["exports"] == len(types) + len(cancel), "Missing or altered cancel evidence")
    for n in cancel:
        anchor = (("eq:thread-direction-transport", "I8") if n.removeprefix("CMBLean.lift_")
                  in {"chart", "fibre", "identity", "pushed_rate", "scaled_rate", "zero", "shift",
                      "i8", "count_test", "bound", "anisotropy"} else ("eq:thread-redshift", "I9"))
        r = active[n]
        require(r["module"] == "CMBLean.LiftCancellation" and r["build_log"] == record["run_url"]
                and (r["paper_label"], r["equation_number"]) == anchor
                and r["claim_id"] == "C9" and r["proof_status"].startswith("LEAN BUILD PASS")
                and r["axiom_report"] == "evidence/lift-cancellation/axioms.json"
                and dict(declaration=n, group="T28", claim="C9") in links,
                "Lift cancellation record disagrees with the inspected build " + n)
    types.update(cancel)
    ax.update(cancel_ax)
    folder = ROOT / "evidence/boost-projection"
    record = json.loads((folder / "verification.json").read_bytes())
    boost = json.loads((folder / "exported-types.json").read_bytes())
    boost_ax = json.loads((folder / "axioms.json").read_bytes())
    require(len(boost) == 15 and boost.keys() == boost_ax.keys() == set(record["new_exports"])
            and not boost.keys() & types.keys() and boost.keys() <= active.keys()
            and record["group_status"] == "CERTIFIED" and record["group"] == "T28"
            and record["claim"] == "C9" and record["previous_types_preserved"] == len(types)
            and record["exports"] == len(types) + len(boost), "Missing or altered boost evidence")
    for n in boost:
        anchor = ("eq:thread-pstf", "I10")
        r = active[n]
        require(r["module"] == "CMBLean.BoostProjection" and r["build_log"] == record["run_url"]
                and (r["paper_label"], r["equation_number"]) == anchor
                and r["claim_id"] == "C9" and r["proof_status"].startswith("LEAN BUILD PASS")
                and r["axiom_report"] == "evidence/boost-projection/axioms.json"
                and dict(declaration=n, group="T28", claim="C9") in links,
                "Boost projection record disagrees with the inspected build " + n)
    types.update(boost)
    ax.update(boost_ax)
    folder = ROOT / "evidence/small-ranks"
    record = json.loads((folder / "verification.json").read_bytes())
    small = json.loads((folder / "exported-types.json").read_bytes())
    small_ax = json.loads((folder / "axioms.json").read_bytes())
    require(len(small) == 8 and small.keys() == small_ax.keys() == set(record["new_exports"])
            and not small.keys() & types.keys() and small.keys() <= active.keys()
            and record["group_status"] == "CERTIFIED" and record["group"] == "T29"
            and record["claim"] == "C1" and record["previous_types_preserved"] == len(types)
            and record["exports"] == len(types) + len(small), "Missing or altered small evidence")
    for n in small:
        anchor = {
            "monopole": ("eq:alignC", "69"),
            "dipole": ("eq:alignC", "69"),
            "dipole_test": ("eq:alignC", "69"),
            "quadrupole": ("eq:alignC eq:rankpres", "69; 74"),
            "octupole": ("eq:alignC eq:rankpres", "69; 74"),
            "beta": ("eq:aligndiff eq:rankpres", "70; 74"),
            "inset": ("fig:threadings eq:aligndiff eq:rankpres", "3; 70; 74"),
            "figure": ("fig:threadings eq:resN eq:resC eq:rankpres", "3; 72; 73; 74"),
        }[n.removeprefix("CMBLean.small_cdm_")]
        r = active[n]
        require(r["module"] == "CMBLean.SmallRanks" and r["build_log"] == record["run_url"]
                and (r["paper_label"], r["equation_number"]) == anchor
                and r["claim_id"] == "C1" and r["proof_status"].startswith("LEAN BUILD PASS")
                and r["axiom_report"] == "evidence/small-ranks/axioms.json"
                and dict(declaration=n, group="T29", claim="C1") in links,
                "Small ranks record disagrees with the inspected build " + n)
    types.update(small)
    ax.update(small_ax)
    folder = ROOT / "evidence/trace-pairs"
    record = json.loads((folder / "verification.json").read_bytes())
    pairs = json.loads((folder / "exported-types.json").read_bytes())
    pairs_ax = json.loads((folder / "axioms.json").read_bytes())
    require(len(pairs) == 7 and pairs.keys() == pairs_ax.keys() == set(record["new_exports"])
            and not pairs.keys() & types.keys() and pairs.keys() <= active.keys()
            and record["group_status"] == "PARTIAL" and record["group"] == "T30"
            and record["claim"] == "C1" and record["previous_types_preserved"] == len(types)
            and record["exports"] == len(types) + len(pairs), "Missing or altered pairs evidence")
    for n in pairs:
        anchor = {
            "card": ("app:longer eq:detrace", "B; 32"),
            "internal": ("app:longer eq:detrace", "B; 32"),
            "metric": ("app:longer eq:detrace", "B; 32"),
            "tensor": ("app:longer eq:detrace", "B; 32"),
            "shear_first": ("app:longer eq:vO", "B; 33"),
            "shear_second": ("app:longer eq:vO", "B; 33"),
            "shear_weight": ("app:longer eq:vO eq:red-s", "B; 33; 28"),
        }[n.removeprefix("CMBLean.trace_pair_")]
        r = active[n]
        require(r["module"] == "CMBLean.TracePairs" and r["build_log"] == record["run_url"]
                and (r["paper_label"], r["equation_number"]) == anchor
                and r["claim_id"] == "C1" and r["proof_status"].startswith("LEAN BUILD PASS")
                and r["axiom_report"] == "evidence/trace-pairs/axioms.json"
                and dict(declaration=n, group="T30", claim="C1") in links,
                "Trace pairs record disagrees with the inspected build " + n)
    types.update(pairs)
    ax.update(pairs_ax)
    folder = ROOT / "evidence/axis-products"
    record = json.loads((folder / "verification.json").read_bytes())
    products = json.loads((folder / "exported-types.json").read_bytes())
    products_ax = json.loads((folder / "axioms.json").read_bytes())
    require(len(products) == 11 and products.keys() == products_ax.keys() == set(record["new_exports"])
            and not products.keys() & types.keys() and products.keys() <= active.keys()
            and record["group_status"] == "CERTIFIED" and record["group"] == "T30"
            and record["claim"] == "C1" and record["previous_types_preserved"] == len(types)
            and record["exports"] == len(types) + len(products), "Missing or altered products evidence")
    for n in products:
        anchor = {
            "shift": ("app:aligned-estimates", "J"),
            "perpendicular": ("app:aligned-estimates", "J"),
            "accel_up": ("eq:c1", "J2"),
            "accel_down": ("eq:kcontr eq:c1 eq:c4", "J1; J2; J5"),
            "shear_up": ("eq:c1 eq:c4", "J2; J5"),
            "shear_down": ("eq:kcontr eq:c4", "J1; J5"),
            "factorise": ("eq:factorise", "J6"),
            "mixed": ("eq:red-s app:longer", "28; B"),
            "newtonian": ("eq:alignN eq:factorise", "68; J6"),
            "cdm": ("eq:alignC eq:rankpres eq:factorise", "69; 74; J6"),
            "limits": ("eq:kcontr eq:factorise", "J1; J6"),
        }[n.removeprefix("CMBLean.axis_product_")]
        r = active[n]
        require(r["module"] == "CMBLean.AxisProducts" and r["build_log"] == record["run_url"]
                and (r["paper_label"], r["equation_number"]) == anchor
                and r["claim_id"] == "C1" and r["proof_status"].startswith("LEAN BUILD PASS")
                and r["axiom_report"] == "evidence/axis-products/axioms.json"
                and dict(declaration=n, group="T30", claim="C1") in links,
                "Axis products record disagrees with the inspected build " + n)
    types.update(products)
    ax.update(products_ax)
    fixture = {**{n: active[n] for n in types}, name: row}
    t = {**types, name: "theorem " + name + " : True"}
    a = {**ax, name: []}
    reports(fixture, t, a)
    reject(reports, fixture, {**t, first: t[first] + " changed"}, a)
    reject(reports, fixture, t, {**a, first: [] if a[first] else ["propext"]})
    reject(reports, fixture, t, {**a, name: ["sorryAx"]})
    reject(reports, fixture, types, a)
    changed = "CMBLean.finite_velocity_projection"
    reject(reports, fixture, {**t, changed: t[changed] + " changed"}, a)
    reject(reports, fixture, t, {**a, changed: [] if a[changed] else ["propext"]})
    changed = "CMBLean.velocity_dipole_shift"
    reject(reports, fixture, {**t, changed: t[changed] + " changed"}, a)
    reject(reports, fixture, t, {**a, changed: [] if a[changed] else ["propext"]})
    changed = "CMBLean.sky_tail_projected_derivative"
    reject(reports, fixture, {**t, changed: t[changed] + " changed"}, a)
    reject(reports, fixture, t, {**a, changed: [] if a[changed] else ["propext"]})
    changed = "CMBLean.brightness_mean_subtraction"
    reject(reports, fixture, {**t, changed: t[changed] + " changed"}, a)
    reject(reports, fixture, t, {**a, changed: [] if a[changed] else ["propext"]})
    changed = "CMBLean.thomson_quadrupole_damping"
    reject(reports, fixture, {**t, changed: t[changed] + " changed"}, a)
    reject(reports, fixture, t, {**a, changed: [] if a[changed] else ["propext"]})
    changed = "CMBLean.density_kernel_reconstruction"
    reject(reports, fixture, {**t, changed: t[changed] + " changed"}, a)
    reject(reports, fixture, t, {**a, changed: [] if a[changed] else ["propext"]})
    changed = "CMBLean.collision_rank_projection"
    reject(reports, fixture, {**t, changed: t[changed] + " changed"}, a)
    reject(reports, fixture, t, {**a, changed: [] if a[changed] else ["propext"]})
    changed = "CMBLean.time_energy_taylor"
    reject(reports, fixture, {**t, changed: t[changed] + " changed"}, a)
    reject(reports, fixture, t, {**a, changed: [] if a[changed] else ["propext"]})
    changed = "CMBLean.observation_bolometric_response"
    reject(reports, fixture, {**t, changed: t[changed] + " changed"}, a)
    reject(reports, fixture, t, {**a, changed: [] if a[changed] else ["propext"]})
    changed = "CMBLean.observer_derivative"
    reject(reports, fixture, {**t, changed: t[changed] + " changed"}, a)
    reject(reports, fixture, t, {**a, changed: [] if a[changed] else ["propext"]})
    changed = "CMBLean.foreground_left_limit"
    reject(reports, fixture, {**t, changed: t[changed] + " changed"}, a)
    reject(reports, fixture, t, {**a, changed: [] if a[changed] else ["propext"]})
    changed = "CMBLean.potential_split_limit"
    reject(reports, fixture, {**t, changed: t[changed] + " changed"}, a)
    reject(reports, fixture, t, {**a, changed: [] if a[changed] else ["propext"]})
    changed = "CMBLean.remapping_quadratic_gap"
    reject(reports, fixture, {**t, changed: t[changed] + " changed"}, a)
    reject(reports, fixture, t, {**a, changed: [] if a[changed] else ["propext"]})
    changed = "CMBLean.coherent_two_plane"
    reject(reports, fixture, {**t, changed: t[changed] + " changed"}, a)
    reject(reports, fixture, t, {**a, changed: [] if a[changed] else ["propext"]})
    changed = "CMBLean.shell_affine_transport"
    reject(reports, fixture, {**t, changed: t[changed] + " changed"}, a)
    reject(reports, fixture, t, {**a, changed: [] if a[changed] else ["propext"]})
    changed = "CMBLean.normalised_source_iff"
    reject(reports, fixture, {**t, changed: t[changed] + " changed"}, a)
    reject(reports, fixture, t, {**a, changed: [] if a[changed] else ["propext"]})
    changed = "CMBLean.incoming_distribution"
    reject(reports, fixture, {**t, changed: t[changed] + " changed"}, a)
    reject(reports, fixture, t, {**a, changed: [] if a[changed] else ["propext"]})
    changed = "CMBLean.slot_measured_ray"
    reject(reports, fixture, {**t, changed: t[changed] + " changed"}, a)
    reject(reports, fixture, t, {**a, changed: [] if a[changed] else ["propext"]})
    changed = "CMBLean.ratio_transport"
    reject(reports, fixture, {**t, changed: t[changed] + " changed"}, a)
    reject(reports, fixture, t, {**a, changed: [] if a[changed] else ["propext"]})
    changed = "CMBLean.moment_integrated"
    reject(reports, fixture, {**t, changed: t[changed] + " changed"}, a)
    reject(reports, fixture, t, {**a, changed: [] if a[changed] else ["propext"]})
    changed = "CMBLean.tilt_transport"
    reject(reports, fixture, {**t, changed: t[changed] + " changed"}, a)
    reject(reports, fixture, t, {**a, changed: [] if a[changed] else ["propext"]})
    changed = "CMBLean.horizontal_i7"
    reject(reports, fixture, {**t, changed: t[changed] + " changed"}, a)
    reject(reports, fixture, t, {**a, changed: [] if a[changed] else ["propext"]})
    changed = "CMBLean.lift_i8"
    reject(reports, fixture, {**t, changed: t[changed] + " changed"}, a)
    reject(reports, fixture, t, {**a, changed: [] if a[changed] else ["propext"]})
    changed = "CMBLean.lift_i9"
    reject(reports, fixture, {**t, changed: t[changed] + " changed"}, a)
    reject(reports, fixture, t, {**a, changed: [] if a[changed] else ["propext"]})
    changed = "CMBLean.boost_i10"
    reject(reports, fixture, {**t, changed: t[changed] + " changed"}, a)
    reject(reports, fixture, t, {**a, changed: [] if a[changed] else ["propext"]})
    changed = "CMBLean.boost_bolometric"
    reject(reports, fixture, {**t, changed: t[changed] + " changed"}, a)
    reject(reports, fixture, t, {**a, changed: [] if a[changed] else ["propext"]})
    changed = "CMBLean.boost_cutoff_test"
    reject(reports, fixture, {**t, changed: t[changed] + " changed"}, a)
    reject(reports, fixture, t, {**a, changed: [] if a[changed] else ["propext"]})
    changed = "CMBLean.small_cdm_quadrupole"
    reject(reports, fixture, {**t, changed: t[changed] + " changed"}, a)
    reject(reports, fixture, t, {**a, changed: [] if a[changed] else ["propext"]})
    changed = "CMBLean.small_cdm_octupole"
    reject(reports, fixture, {**t, changed: t[changed] + " changed"}, a)
    reject(reports, fixture, t, {**a, changed: [] if a[changed] else ["propext"]})
    changed = "CMBLean.small_cdm_inset"
    reject(reports, fixture, {**t, changed: t[changed] + " changed"}, a)
    reject(reports, fixture, t, {**a, changed: [] if a[changed] else ["propext"]})
    changed = "CMBLean.trace_pair_metric"
    reject(reports, fixture, {**t, changed: t[changed] + " changed"}, a)
    reject(reports, fixture, t, {**a, changed: [] if a[changed] else ["propext"]})
    changed = "CMBLean.trace_pair_tensor"
    reject(reports, fixture, {**t, changed: t[changed] + " changed"}, a)
    reject(reports, fixture, t, {**a, changed: [] if a[changed] else ["propext"]})
    changed = "CMBLean.trace_pair_shear_weight"
    reject(reports, fixture, {**t, changed: t[changed] + " changed"}, a)
    reject(reports, fixture, t, {**a, changed: [] if a[changed] else ["propext"]})
    changed = "CMBLean.axis_product_accel_down"
    reject(reports, fixture, {**t, changed: t[changed] + " changed"}, a)
    reject(reports, fixture, t, {**a, changed: [] if a[changed] else ["propext"]})
    changed = "CMBLean.axis_product_shear_up"
    reject(reports, fixture, {**t, changed: t[changed] + " changed"}, a)
    reject(reports, fixture, t, {**a, changed: [] if a[changed] else ["propext"]})
    changed = "CMBLean.axis_product_cdm"
    reject(reports, fixture, {**t, changed: t[changed] + " changed"}, a)
    reject(reports, fixture, t, {**a, changed: [] if a[changed] else ["propext"]})
    changed = "CMBLean.axis_product_limits"
    reject(reports, fixture, {**t, changed: t[changed] + " changed"}, a)
    reject(reports, fixture, t, {**a, changed: [] if a[changed] else ["propext"]})
    print(f"PASS: {len(prior)} retained, {len(active)} active, temporary extension and 90 rejections.")


if __name__ == "__main__":
    main()
