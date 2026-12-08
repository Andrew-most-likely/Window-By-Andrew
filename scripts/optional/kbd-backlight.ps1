# Keyboard backlight control for ASUS laptops, without ASUS apps.
# Uses the ASUS System Control Interface driver (\\.\ATKACPI).
# Usage: kbd.ps1 [status|off|low|medium|high]
param([ValidateSet('status','off','low','medium','high')][string]$Level = 'status')

Add-Type -TypeDefinition @'
using System;
using System.ComponentModel;
using System.Runtime.InteropServices;
using Microsoft.Win32.SafeHandles;

public static class AtkAcpi {
    [DllImport("kernel32.dll", SetLastError = true, CharSet = CharSet.Unicode)]
    static extern SafeFileHandle CreateFile(string name, uint access, uint share, IntPtr sec,
        uint disposition, uint flags, IntPtr template);

    [DllImport("kernel32.dll", SetLastError = true)]
    static extern bool DeviceIoControl(SafeFileHandle h, uint code, byte[] input, int inSize,
        byte[] output, int outSize, out int returned, IntPtr overlapped);

    public static int Call(uint method, uint[] args) {
        using (var h = CreateFile(@"\\.\ATKACPI", 0xC0000000, 3, IntPtr.Zero, 3, 0x80, IntPtr.Zero)) {
            if (h.IsInvalid) throw new Win32Exception();
            var input = new byte[8 + args.Length * 4];
            BitConverter.GetBytes(method).CopyTo(input, 0);
            BitConverter.GetBytes(args.Length * 4).CopyTo(input, 4);
            Buffer.BlockCopy(args, 0, input, 8, args.Length * 4);
            var output = new byte[16];
            int returned;
            if (!DeviceIoControl(h, 0x0022240C, input, input.Length, output, output.Length, out returned, IntPtr.Zero))
                throw new Win32Exception();
            return BitConverter.ToInt32(output, 0);
        }
    }
}
'@

$DSTS = [uint32]0x53545344   # read
$DEVS = [uint32]0x53564544   # write
$KBD  = [uint32]0x00050021   # keyboard backlight

if ($Level -ne 'status') {
    $value = [uint32](0x80 + @{ off = 0; low = 1; medium = 2; high = 3 }[$Level])
    $result = [AtkAcpi]::Call($DEVS, [uint32[]]@($KBD, $value))
    "Set '$Level' (driver returned $result)"
}

$raw = [AtkAcpi]::Call($DSTS, [uint32[]]@($KBD, 0))
'Raw status: 0x{0:X8}' -f $raw
