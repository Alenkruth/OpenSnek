import Foundation

/// Button slots of the standard Basilisk V3 Pro 35K over Bluetooth.
extension DeviceProfiles {
    /// The standard Basilisk V3 Pro 35K has two more buttons than the shared family table: the Scroll Mode Toggle (slot 14,
    /// factory block `07 01 04`) and the Profile Button (slot 106, factory block `12 01 01`). Both blocks were read from a stored profile
    /// over Bluetooth. The app shows their mapping and keeps them read-only, as the V3 family documents for these slots.
    public static let basiliskV3Pro35KBluetoothButtonSlots: [ButtonSlotDescriptor] = (basiliskV3FamilyButtonSlots + [ButtonSlotDescriptor(slot: 14, friendlyName: "Scroll Mode Toggle", defaultKind: .default), ButtonSlotDescriptor(slot: 106, friendlyName: "Profile Button", defaultKind: .default)])
        .sorted { $0.slot < $1.slot }
    public static let basiliskV3Pro35KBluetoothReadOnlyButtonSlots: [DocumentedButtonSlot] = [
        DocumentedButtonSlot(descriptor: ButtonSlotDescriptor(slot: 14, friendlyName: "Scroll Mode Toggle", defaultKind: .default), access: .protocolReadOnly, note: "OpenSnek can see this button, but the mouse does not let apps remap it yet."),
        DocumentedButtonSlot(descriptor: ButtonSlotDescriptor(slot: 106, friendlyName: "Profile Button", defaultKind: .default), access: .protocolReadOnly, note: "OpenSnek can see this button, but profile-button remap ACK/readback is not stable enough to expose yet.")
    ]
}
