"""
FwdView × Nagarro Deal Structure — Complex Plane Fractal Visualisation

Parses deal_structure.xml and renders deliverables as fractal trees on the
complex plane z = r·e^(iθ), with:
  r ∈ [0,1]  → T&M foundation phase
  r ∈ [1,2]  → Partner track growth phase

Run:
    python plot_deal.py [deal_structure.xml]
Output:
    deal_complex_plane.png
"""

import sys
import xml.etree.ElementTree as ET
import numpy as np
import matplotlib.pyplot as plt
import matplotlib.patches as mpatches
from matplotlib.lines import Line2D

PHASE_REGIONS = {"foundation": (0.0, 1.0), "growth": (1.0, 2.0)}


def polar_z(r: float, theta_deg: float) -> complex:
    return r * np.exp(1j * np.deg2rad(theta_deg))


def fractal_branches(r, theta_deg, depth, max_depth, scale, delta_deg, r_min, r_max):
    """Return list of (z_start, z_end, depth) line segments for a fractal tree."""
    if depth >= max_depth:
        return []
    decay = 0.65 ** depth
    r_step = (r_max - r_min) * scale * decay * 0.45
    segments = []
    z_parent = polar_z(r, theta_deg)
    for sign in (+1, -1):
        r_child = float(np.clip(r + r_step, r_min + 0.03, r_max - 0.03))
        theta_child = theta_deg + sign * delta_deg * decay
        z_child = polar_z(r_child, theta_child)
        segments.append((z_parent, z_child, depth))
        segments.extend(
            fractal_branches(r_child, theta_child, depth + 1, max_depth,
                             scale, delta_deg, r_min, r_max)
        )
    return segments


def parse_xml(path: str):
    tree = ET.parse(path)
    root = tree.getroot()

    tracks = {}
    for t in root.findall(".//track"):
        tracks[t.get("id")] = {
            "label": t.get("label"),
            "color": t.get("color"),
            "theta_start": float(t.get("theta_start_deg")),
            "theta_end": float(t.get("theta_end_deg")),
        }

    deliverables = []
    for d in root.findall(".//deliverable"):
        tid = d.get("track")
        phase = d.get("phase")
        r_min, r_max = PHASE_REGIONS[phase]
        deliverables.append({
            "id": d.get("id"),
            "name": d.find("name").text,
            "track": tid,
            "phase": phase,
            "r": float(d.find("r").text),
            "theta_deg": float(d.find("theta_deg").text),
            "weight": float(d.find("weight").text),
            "fractal_depth": int(d.find("fractal_depth").text),
            "fractal_scale": float(d.find("fractal_scale").text),
            "fractal_delta_deg": float(d.find("fractal_delta_deg").text),
            "partner_path_contribution": float(d.find("partner_path_contribution").text),
            "unique_value": d.find("unique_value").text,
            "color": tracks[tid]["color"],
            "r_min": r_min,
            "r_max": r_max,
        })

    pp_threshold = float(root.find(".//happy_path_threshold").text)
    metrics = [
        (m.get("id"), m.get("type"), m.text)
        for m in root.findall(".//metric")
    ]
    return tracks, deliverables, pp_threshold, metrics


def draw_region_fill(ax, r_inner, r_outer, color, alpha=0.07, n=360):
    th = np.linspace(0, 2 * np.pi, n)
    xo, yo = r_outer * np.cos(th), r_outer * np.sin(th)
    xi, yi = r_inner * np.cos(th[::-1]), r_inner * np.sin(th[::-1])
    ax.fill(np.concatenate([xo, xi]), np.concatenate([yo, yi]),
            color=color, alpha=alpha, zorder=0)


def plot(xml_path: str = "deal_structure.xml"):
    tracks, deliverables, pp_threshold, metrics = parse_xml(xml_path)

    fig, ax = plt.subplots(figsize=(14, 14))
    ax.set_aspect("equal")
    ax.set_facecolor("#07071A")
    fig.patch.set_facecolor("#07071A")

    th = np.linspace(0, 2 * np.pi, 720)

    # Foundation region [0,1]
    draw_region_fill(ax, 0.0, 1.0, "#2E86AB", alpha=0.06)
    # Growth region [1,2]
    draw_region_fill(ax, 1.0, 2.0, "#F18F01", alpha=0.06)

    # Radial grid rings
    for r, ls, lw, alpha in [(0.5, ":", 0.7, 0.25), (1.0, "--", 1.2, 0.40),
                              (1.5, ":", 0.7, 0.20), (2.0, "-",  1.2, 0.35)]:
        ax.plot(r * np.cos(th), r * np.sin(th),
                color="white", linestyle=ls, linewidth=lw, alpha=alpha, zorder=1)

    # Track sector radials
    for tid, t in tracks.items():
        for deg in (t["theta_start"], t["theta_end"]):
            rad = np.deg2rad(deg)
            ax.plot([0, 2.1 * np.cos(rad)], [0, 2.1 * np.sin(rad)],
                    color=t["color"], linewidth=0.6, alpha=0.15, zorder=1)
        mid = np.deg2rad((t["theta_start"] + t["theta_end"]) / 2)
        ax.text(2.35 * np.cos(mid), 2.35 * np.sin(mid), t["label"],
                color=t["color"], fontsize=9, ha="center", va="center",
                fontweight="bold", alpha=0.85, zorder=6)

    # Region labels (outer ring)
    ax.text(0, -0.55, "T&M Foundation\n[0, 1]",
            color="#4A90D9", fontsize=7.5, ha="center", alpha=0.6,
            fontstyle="italic", zorder=6)
    ax.text(0, -1.55, "Partner Track\n[1, 2]",
            color="#F18F01", fontsize=7.5, ha="center", alpha=0.6,
            fontstyle="italic", zorder=6)

    # Fractal branches + deliverable points
    for d in deliverables:
        color = d["color"]
        segs = fractal_branches(
            d["r"], d["theta_deg"], 0, d["fractal_depth"],
            d["fractal_scale"], d["fractal_delta_deg"],
            d["r_min"], d["r_max"],
        )
        for z_s, z_e, depth in segs:
            ax.plot([z_s.real, z_e.real], [z_s.imag, z_e.imag],
                    color=color,
                    alpha=0.55 * (0.6 ** depth),
                    linewidth=1.4 * (0.72 ** depth),
                    zorder=2)

        z = polar_z(d["r"], d["theta_deg"])
        sz = 60 + d["weight"] * 120 + d["partner_path_contribution"] * 180
        ax.scatter(z.real, z.imag, s=sz, color=color,
                   edgecolors="white", linewidths=0.7, alpha=0.95, zorder=5)

        # ID label just outside the point
        rad_label = np.deg2rad(d["theta_deg"] + 4)
        r_label = d["r"] + 0.09
        ax.text(r_label * np.cos(rad_label), r_label * np.sin(rad_label),
                d["id"], color="white", fontsize=6.2, alpha=0.72, zorder=6)

    # Partner path arc (foundation deliverables' cumulative contribution)
    total = sum(d["partner_path_contribution"] for d in deliverables)
    foundation_frac = sum(
        d["partner_path_contribution"] for d in deliverables if d["phase"] == "foundation"
    ) / total
    arc = np.linspace(0, 2 * np.pi * foundation_frac, 300)
    ax.plot(np.cos(arc), np.sin(arc),
            color="#00FF88", linewidth=2.5, alpha=0.85, zorder=4)

    # Happy-path threshold arc (dotted, golden)
    thresh_arc = np.linspace(0, 2 * np.pi * pp_threshold, 300)
    ax.plot(np.cos(thresh_arc), np.sin(thresh_arc),
            color="#FFD700", linewidth=1.3, linestyle=":", alpha=0.55, zorder=3)

    # Origin
    ax.scatter(0, 0, s=100, color="white", marker="+", linewidths=2, zorder=7)
    ax.text(0.06, 0.06, "deal\nstart", color="white", fontsize=6.5,
            alpha=0.5, zorder=7)

    # Metrics table (bottom-left)
    lines = ["PARTNER PATH METRICS", "─" * 34]
    for m_id, m_type, m_text in metrics:
        tag = f"[{m_type[:3].upper()}]"
        lines.append(f"{tag}  {m_text}")
    ax.text(-2.55, -2.55, "\n".join(lines),
            color="#AAAACC", fontsize=5.8, va="bottom", ha="left",
            fontfamily="monospace",
            bbox=dict(boxstyle="round,pad=0.5", facecolor="#12122A",
                      alpha=0.80, edgecolor="#33336A"),
            zorder=6)

    # Legend
    legend_handles = [
        plt.scatter([], [], color=t["color"], s=70, edgecolors="white",
                    linewidths=0.5, label=t["label"])
        for t in tracks.values()
    ] + [
        Line2D([0], [0], color="#00FF88", linewidth=2,
               label=f"Foundation path progress ({foundation_frac:.0%})"),
        Line2D([0], [0], color="#FFD700", linewidth=1.2, linestyle=":",
               label=f"Happy-path threshold ({pp_threshold:.0%})"),
        Line2D([0], [0], color="white", linewidth=1, linestyle="--", alpha=0.5,
               label="|z|=1  T&M → Partner threshold"),
        Line2D([0], [0], color="white", linewidth=1, alpha=0.4,
               label="|z|=2  Partner horizon"),
    ]
    ax.legend(handles=legend_handles, loc="lower right",
              facecolor="#12122A", edgecolor="#33336A",
              labelcolor="white", fontsize=7.5, framealpha=0.85)

    ax.set_title(
        "FwdView × Nagarro — Deal Structure on Complex Plane\n"
        r"$z = r\,e^{i\theta}$ | Foundation $r\!\in\![0,1]$ · Partner Track $r\!\in\![1,2]$",
        color="white", fontsize=12, pad=14, fontweight="bold",
    )
    ax.set_xlim(-2.7, 2.7)
    ax.set_ylim(-2.7, 2.7)
    ax.set_xlabel("Re(z)  →  Execution confidence", color="#7777AA", fontsize=9)
    ax.set_ylabel("Im(z)  →  Strategic optionality", color="#7777AA", fontsize=9)
    ax.tick_params(colors="#555577")
    for sp in ax.spines.values():
        sp.set_color("#222244")

    plt.tight_layout()
    out = "deal_complex_plane.png"
    plt.savefig(out, dpi=150, bbox_inches="tight",
                facecolor="#07071A", edgecolor="none")
    print(f"Saved: {out}")
    plt.close()


if __name__ == "__main__":
    xml_path = sys.argv[1] if len(sys.argv) > 1 else "deal_structure.xml"
    plot(xml_path)
