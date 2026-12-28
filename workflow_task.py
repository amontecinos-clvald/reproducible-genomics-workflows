import sys
from pathlib import Path
mode=sys.argv[1]
if mode=="generate":
 sample=sys.argv[2]; out=Path(sys.argv[3]); out.parent.mkdir(parents=True,exist_ok=True); out.write_text(">"+sample+"\n"+{"Sample_001":"ACGTACGT","Sample_002":"GCGCACGT"}[sample]+"\n")
elif mode=="qc":
 seq="".join(x.strip() for x in Path(sys.argv[2]).read_text().splitlines() if not x.startswith(">")); assert seq and set(seq)<=set("ACGT"); out=Path(sys.argv[3]);out.parent.mkdir(parents=True,exist_ok=True);out.write_text(Path(sys.argv[2]).stem+"\t"+str(len(seq))+"\t"+str(sum(x in "GC" for x in seq)/len(seq))+"\n")
elif mode=="merge":
 out=Path(sys.argv[2]);out.parent.mkdir(parents=True,exist_ok=True);out.write_text("sample\tbp\tGC\n"+"".join(Path(p).read_text() for p in sys.argv[3:]))
else:raise ValueError(mode)
