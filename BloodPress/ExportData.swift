enum ExportData {
        
    static func convertToCSV(mPoints: [MPoint]) -> String {
        var csvString: String = "date,systolic,diastolic,pulse,note\n"
        for mp in mPoints {
            let row = "\(mp.date),\(mp.systolic),\(mp.diastolic),\(mp.pulse),\(mp.note)\n"
            csvString.append(row)
        }
        return csvString
    }
    
}


