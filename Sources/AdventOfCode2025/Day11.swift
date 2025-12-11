import Foundation

public class Day11 {
    var deviceMap: [String: Device] = [:]

    public init() {}

    public func run(
        instructions: [String]
    ) -> Int {
        getDevices(definitions: instructions)

        let start = deviceMap["you"]!
        let result = travelDevices(device: start)

        return result
    }

    public func travelDevices(device: Device) -> Int {
        // If we're at "out", we found a complete path
        if device.idetifier == "out" {
            return 1
        }
        var count = 0

        // Travel each device and follow its path
        for next in device.connections {
            count += travelDevices(device: next)
        }
        return count
    }

    public func getDevices(definitions: [String]) {
        for definition in definitions {
            // Split Machien Identifier and Connections
            let parts = definition.components(separatedBy: ":")
            let id = parts[0]

            let machine = self.getOrCreateDevice(id: id)

            // Split individual Connections and link them to the current device
            for connection in parts[1].trimmingCharacters(in: .whitespaces).components(
                separatedBy: " ")
            {
                let connectedMachine = self.getOrCreateDevice(id: connection)
                machine.addConnection(device: connectedMachine)
            }
        }
    }

    public func getOrCreateDevice(id: String) -> Device {
        var machine = deviceMap[id]
        if machine == nil {
            machine = Device.init(id: id)
            deviceMap[id] = machine
        }
        return machine!
    }
}

public class Device {
    public var idetifier: String
    public var connections: [Device] = []

    public init(id: String) {
        self.idetifier = id
    }

    public func addConnection(device: Device) {
        self.connections.append(device)
    }
}
