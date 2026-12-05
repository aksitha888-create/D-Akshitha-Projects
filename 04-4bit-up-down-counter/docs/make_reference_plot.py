# Draws the EXPECTED waveform from a Python model of the testbench stimulus.
# This is a reference diagram, not simulator output.
import matplotlib; matplotlib.use("Agg")
import matplotlib.pyplot as plt
seq = [(1,0,1)]*2 + [(0,1,1)]*20 + [(0,0,1)]*4 + [(0,1,0)]*20 + [(1,1,0)] + [(0,1,1)]*5 + [(0,1,0)]*3 + [(0,0,0)]*2
cnt, c = [], 0
for r,e,u in seq:
    cnt.append(c)
    if r: c = 0
    elif e: c = (c+1)%16 if u else (c-1)%16
n = len(seq); xs = list(range(n+1))
fig, ax = plt.subplots(5,1, figsize=(14,7), sharex=True)
for i in range(n): ax[0].plot([i,i,i+.5,i+.5,i+1],[0,1,1,0,0],'b',lw=1)
ax[0].set_ylabel("clk",rotation=0,labelpad=30); ax[0].set_yticks([])
for a,k,name in ((ax[1],0,"rst"),(ax[2],1,"en"),(ax[3],2,"up_down")):
    v=[s[k] for s in seq]; a.step(xs, v+[v[-1]], where="post"); a.set_ylabel(name,rotation=0,labelpad=30); a.set_yticks([0,1])
ax[4].step(xs, cnt+[cnt[-1]], where="post", color="g"); ax[4].set_ylabel("count",rotation=0,labelpad=30); ax[4].set_yticks([0,5,10,15])
ax[4].set_xlabel("clock cycle")
fig.suptitle("Expected waveform of counter_4bit (reference model of the testbench stimulus)")
plt.tight_layout(); plt.savefig("expected_waveform.png", dpi=130)
