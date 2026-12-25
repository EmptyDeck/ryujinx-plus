# delta = gzip( "RXP1" u32 nops, nops*(u32 oldoff,u32 copylen,u32 litlen), literals )
import sys,struct,gzip,bsdiff4,bsdiff4.format,time
old=open(sys.argv[1],'rb').read();new=open(sys.argv[2],'rb').read();t=time.time()
ctrl,diff,extra=bsdiff4.core.diff(old,new)
MIN=16
ops=[];lits=[];cur=None;pending=bytearray()
def copy(off,n):
    global pending
    # op: literals first, then copy
    ops.append((len(pending),off,n));lits.append(bytes(pending));pending=bytearray()
import re
op=np=dp=ep=0
for x,y,z in bsdiff4.format.unpack_control_block(ctrl):
    d=diff[dp:dp+x];p=0
    for m in re.finditer(rb'\0{%d,}'%MIN,d):
        pending+=new[np+p:np+m.start()];copy(op+m.start(),m.end()-m.start());p=m.end()
    pending+=new[np+p:np+x]
    np+=x;op+=x;dp+=x
    pending+=extra[ep:ep+y];np+=y;ep+=y;op+=z
if pending:copy(0,0)
L=b''.join(lits)
a=lambda i:b''.join(struct.pack('<I',o[i]) for o in ops)
blob=b'RXP1'+struct.pack('<I',len(ops))+a(0)+a(1)+a(2)+L
z=gzip.compress(blob,9,mtime=0);open(sys.argv[3],'wb').write(z)
# self check
r=bytearray();q=8+12*len(ops)
for l,o,n in ops:r+=blob[q:q+l];q+=l;r+=old[o:o+n]
print(sys.argv[3],'ops',len(ops),'lit',len(L),'gz',len(z),'ok',bytes(r)==new,round(time.time()-t),'s')
assert bytes(r)==new
