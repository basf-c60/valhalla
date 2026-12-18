import sys
from skoolkit.snapshot import Snapshot
s=Snapshot.get(sys.argv[1]); open(sys.argv[2],'wb').write(bytes(s.ram(-1)))
