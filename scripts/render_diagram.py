"""Draw the 2xx retransmission timeline that ends in a BYE at 64*T1.
usage: python3 scripts/render_diagram.py docs/ack-timeout-timeline.png
Numbers are the RFC 3261 defaults (T1 = 500 ms, T2 = 4 s); the call itself is a synthetic illustration."""
import sys
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt

out = sys.argv[1]
T1, T2 = 0.5, 4.0
sched, t, iv = [0.0], 0.0, T1
while t + iv < 64 * T1:
    t += iv; sched.append(t); iv = min(iv * 2, T2)

fig, ax = plt.subplots(figsize=(13, 6.4), dpi=110)
ax.set_xlim(-7.2, 35.2); ax.set_ylim(-0.1, 4.5); ax.axis('off')
MONO = 'DejaVu Sans Mono'
Y_UAS, Y_UAC = 3.25, 1.05
for y, name, sub in [(Y_UAS, 'UAS (callee)', 'behind NAT\nContact: 192.168.1.20'), (Y_UAC, 'UAC (caller)', 'public')]:
    ax.plot([0, 33.5], [y, y], color='#888', lw=1.2)
    ax.text(-0.4, y - 0.04, name, ha='right', va='top', fontsize=11.5, weight='bold')
    ax.text(-0.4, y - 0.3, sub, ha='right', va='top', fontsize=8.6, family=MONO, color='#555')

for i, s in enumerate(sched):
    ax.annotate('', xy=(s + 0.12, Y_UAC + 0.05), xytext=(s, Y_UAS - 0.05),
                arrowprops=dict(arrowstyle='-|>', color='#2171b5', lw=1.8, mutation_scale=13))
    # ACK goes back towards the private Contact and dies
    ax.annotate('', xy=(s + 0.55, 2.35), xytext=(s + 0.2, Y_UAC + 0.08),
                arrowprops=dict(arrowstyle='-', color='#d94801', lw=1.3, ls=(0, (3, 2))))
    ax.text(s + 0.6, 2.42, '✗', color='#cb181d', fontsize=10, ha='center', va='bottom', weight='bold')
    if i:
        gap = s - sched[i - 1]
        ax.text((s + sched[i - 1]) / 2, Y_UAS + 0.18, f'{gap:g}', ha='center', fontsize=8.2, family=MONO, color='#2171b5')
    ax.text(s, Y_UAS + 0.48 if i % 2 else Y_UAS + 0.7, f'{s:g}', ha='center', fontsize=8.2, family=MONO, color='#333')

ax.text(-0.4, Y_UAS + 0.58, '200 OK sent at (s)', ha='right', fontsize=9, family=MONO, color='#333')
ax.text(-0.4, Y_UAS + 0.18, 'interval (s)', ha='right', fontsize=9, family=MONO, color='#2171b5')
ax.annotate('', xy=(32.0 + 0.12, Y_UAC + 0.05), xytext=(32.0, Y_UAS - 0.05),
            arrowprops=dict(arrowstyle='-|>', color='#cb181d', lw=2.6, mutation_scale=18))
ax.text(32.25, 2.15, 'BYE\n@ 32 s\n= 64*T1', fontsize=10.5, weight='bold', color='#cb181d', va='center')
ax.text(14, 0.42, '200 OK retransmitted: interval starts at T1 = 500 ms, doubles, capped at T2 = 4 s (RFC 3261 13.3.1.4).',
        ha='center', fontsize=10, color='#2171b5')
ax.text(14, 0.08, 'Every ACK goes to the 200 OK Contact (no Record-Route), a private address the caller cannot reach.   Synthetic illustration.',
        ha='center', fontsize=9.4, color='#d94801')
ax.text(14, 4.38, 'Why the call drops at exactly 32 seconds: 11 copies of the 200 OK, zero ACKs received',
        ha='center', fontsize=13, weight='bold')
plt.tight_layout(); plt.savefig(out, facecolor='white'); print(out)
