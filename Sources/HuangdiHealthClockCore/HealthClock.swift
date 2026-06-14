import Foundation

public struct HealthPeriod: Identifiable, Equatable {
    public let id: String
    public let name: String
    public let modernTimeRange: String
    public let meridian: String
    public let recommended: [String]
    public let avoided: [String]
    public let reminder: String
    public let startHour: Int
    public let endHour: Int

    public init(
        id: String,
        name: String,
        modernTimeRange: String,
        meridian: String,
        recommended: [String],
        avoided: [String],
        reminder: String,
        startHour: Int,
        endHour: Int
    ) {
        self.id = id
        self.name = name
        self.modernTimeRange = modernTimeRange
        self.meridian = meridian
        self.recommended = recommended
        self.avoided = avoided
        self.reminder = reminder
        self.startHour = startHour
        self.endHour = endHour
    }
}

public enum HealthClock {
    public static let periods: [HealthPeriod] = [
        HealthPeriod(
            id: "zi",
            name: "子时",
            modernTimeRange: "23:00-00:59",
            meridian: "胆经",
            recommended: ["准备入睡", "保持环境安静", "减少屏幕刺激"],
            avoided: ["熬夜加班", "夜宵饮酒", "剧烈运动"],
            reminder: "夜深宜静，给身体一个收束的信号。",
            startHour: 23,
            endHour: 0
        ),
        HealthPeriod(
            id: "chou",
            name: "丑时",
            modernTimeRange: "01:00-02:59",
            meridian: "肝经",
            recommended: ["深度休息", "保持睡眠连续", "避免被通知打断"],
            avoided: ["情绪争执", "继续工作", "进食油腻"],
            reminder: "此时贵在熟睡，让夜晚真正安静下来。",
            startHour: 1,
            endHour: 2
        ),
        HealthPeriod(
            id: "yin",
            name: "寅时",
            modernTimeRange: "03:00-04:59",
            meridian: "肺经",
            recommended: ["继续睡眠", "注意卧室空气", "醒来时慢慢呼吸"],
            avoided: ["过早起身忙碌", "受寒吹风", "焦虑刷手机"],
            reminder: "天未亮，先把呼吸和节奏放轻。",
            startHour: 3,
            endHour: 4
        ),
        HealthPeriod(
            id: "mao",
            name: "卯时",
            modernTimeRange: "05:00-06:59",
            meridian: "大肠经",
            recommended: ["温和起床", "喝温水", "整理晨间排便节律"],
            avoided: ["赖床过久", "空腹猛喝冰饮", "起床太急"],
            reminder: "清晨慢启动，让一天从通畅开始。",
            startHour: 5,
            endHour: 6
        ),
        HealthPeriod(
            id: "chen",
            name: "辰时",
            modernTimeRange: "07:00-08:59",
            meridian: "胃经",
            recommended: ["吃好早餐", "补充温热饮食", "安排轻量通勤"],
            avoided: ["不吃早饭", "暴饮暴食", "边赶路边狼吞虎咽"],
            reminder: "早餐从容一点，上午会更稳。",
            startHour: 7,
            endHour: 8
        ),
        HealthPeriod(
            id: "si",
            name: "巳时",
            modernTimeRange: "09:00-10:59",
            meridian: "脾经",
            recommended: ["处理重点任务", "保持坐姿舒展", "少量饮水"],
            avoided: ["频繁吃零食", "久坐不动", "多任务切换"],
            reminder: "上午精力正适合专注，把难事先推进。",
            startHour: 9,
            endHour: 10
        ),
        HealthPeriod(
            id: "wu",
            name: "午时",
            modernTimeRange: "11:00-12:59",
            meridian: "心经",
            recommended: ["从容午餐", "饭后短暂散步", "午间闭目休息"],
            avoided: ["饭后立刻高压会议", "情绪激动", "过量咖啡"],
            reminder: "中午宜缓，给心神留一点空白。",
            startHour: 11,
            endHour: 12
        ),
        HealthPeriod(
            id: "wei",
            name: "未时",
            modernTimeRange: "13:00-14:59",
            meridian: "小肠经",
            recommended: ["轻量整理", "消化信息", "短时午休后回到工作"],
            avoided: ["午睡过久", "饭后久坐", "立刻吃甜点加餐"],
            reminder: "下午刚开始，先清理再加速。",
            startHour: 13,
            endHour: 14
        ),
        HealthPeriod(
            id: "shen",
            name: "申时",
            modernTimeRange: "15:00-16:59",
            meridian: "膀胱经",
            recommended: ["补水", "伸展肩颈背部", "推进协作沟通"],
            avoided: ["憋尿", "连续久坐", "用甜食硬撑精神"],
            reminder: "起身伸展一下，身体也需要刷新。",
            startHour: 15,
            endHour: 16
        ),
        HealthPeriod(
            id: "you",
            name: "酉时",
            modernTimeRange: "17:00-18:59",
            meridian: "肾经",
            recommended: ["收尾工作", "温和运动", "晚餐不过量"],
            avoided: ["过度透支", "重口味晚餐", "临近下班硬扛高压"],
            reminder: "傍晚重在收，不把白天的紧绷带进夜里。",
            startHour: 17,
            endHour: 18
        ),
        HealthPeriod(
            id: "xu",
            name: "戌时",
            modernTimeRange: "19:00-20:59",
            meridian: "心包经",
            recommended: ["陪伴家人", "放松散步", "做低刺激娱乐"],
            avoided: ["继续高强度工作", "情绪内耗", "饭后立刻躺平"],
            reminder: "晚上适合松下来，把注意力还给生活。",
            startHour: 19,
            endHour: 20
        ),
        HealthPeriod(
            id: "hai",
            name: "亥时",
            modernTimeRange: "21:00-22:59",
            meridian: "三焦经",
            recommended: ["准备睡眠", "热水泡脚或洗漱", "调暗灯光"],
            avoided: ["刷短视频到深夜", "大量进食", "激烈讨论工作"],
            reminder: "睡前少一点刺激，明天多一点清明。",
            startHour: 21,
            endHour: 22
        )
    ]

    public static func period(for date: Date, calendar: Calendar = .current) -> HealthPeriod {
        let hour = calendar.component(.hour, from: date)
        return periods.first { period in
            if period.startHour <= period.endHour {
                return hour >= period.startHour && hour <= period.endHour
            }
            return hour >= period.startHour || hour <= period.endHour
        } ?? periods[0]
    }
}
