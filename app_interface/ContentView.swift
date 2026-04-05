//
//  ContentView.swift
//  app_interface
//
//  Created by 楊哲鈞Owen on 2026/4/5.
//

import SwiftUI

// MARK: - 圖示大小設定（在這裡統一調整所有圖示的倍率）
struct IconSizeConfig {
    // 可調整的倍率（統一在這裡微調整）
    static let customerServiceScale: CGFloat = 1.0    // 客服圖示（基準 40pt）
    static let quickActionScale: CGFloat = 0.7        // 轉帳/外幣/繳費/手機提款（基準 56pt）
    static let pointerScale: CGFloat = 1.2            // 促銷箭頭圖示（基準 24pt）
    static let eyeScale: CGFloat = 1.0                // 存款眼睛圖示（基準 20pt）
    static let cubeLogoScale: CGFloat = 0.9           // CUBE logo（基準 32pt）
    static let loanIconScale: CGFloat = 1.0           // 貸款圖示（基準 26pt）
    static let scanIconScale: CGFloat = 1.0           // 掃描圖示（基準 28pt）
    static let moneyIconScale: CGFloat = 1.2          // 隱藏金額圖示（基準 16pt）

    // 計算後的實際尺寸（全專案統一使用）
    static let customerService: CGFloat = 40 * customerServiceScale
    static let quickAction: CGFloat = 56 * quickActionScale
    static let pointer: CGFloat = 24 * pointerScale
    static let eye: CGFloat = 20 * eyeScale
    static let cubeLogo: CGFloat = 32 * cubeLogoScale
    static let loanIcon: CGFloat = 26 * loanIconScale
    static let scan: CGFloat = 28 * scanIconScale
    static let money: CGFloat = 16 * moneyIconScale
}

struct ContentView: View {
    var body: some View {
        ZStack(alignment: .bottom) {
            // 主要內容區域
            ScrollView {
                VStack(spacing: 0) {
                    // 頂部導航欄
                    TopNavigationBar()
                    
                    // 主要內容
                    VStack(spacing: 16) {
                        // 搜尋欄
                        SearchBar()
                        
                        // 快捷功能區
                        QuickActionsSection()
                        
                        // 促銷橫幅
                        PromotionalBanner()
                        
                        // 存款區塊
                        DepositSection()
                        
                        // 信用卡區塊
                        CreditCardSection()
                        
                        // 底部空白，避免被 TabBar 遮擋
                        Color.clear.frame(height: 80)
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
                }
            }
            .background(
                LinearGradient(
                    colors: [
                        Color(red: 0.92, green: 0.95, blue: 0.96),
                        Color(red: 0.88, green: 0.94, blue: 0.93)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
            )
            
            // 底部 TabBar
            BottomTabBar()
        }
        .edgesIgnoringSafeArea(.bottom)
    }
}

// MARK: - 頂部導航欄
struct TopNavigationBar: View {
    // 🔧 在這裡填入您的圖片檔名（從 Assets）
    let customerServiceIconName = "customer-service-icon"  // ⬅️ 修改這裡的檔名
    let scanIconName = "scan"  // ⬅️ 修改這裡為你的掃描圖示資產檔名
    let userAvatarName: String? = "Profile"
    
    var body: some View {
        HStack(spacing: 12) {
            // 用戶頭像和姓名
            HStack(spacing: 8) {
                // 頭像
                if let avatarName = userAvatarName {
                    Image(avatarName)
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: 44, height: 44)
                        .clipShape(Circle())
                } else {
                    // 預設頭像 - 淡藍綠色圓形
                    ZStack {
                        Circle()
                            .fill(Color(red: 0.68, green: 0.82, blue: 0.82))
                        Image(systemName: "person.fill")
                            .font(.system(size: 20))
                            .foregroundColor(.white)
                    }
                    .frame(width: 44, height: 44)
                }
                
                Text("楊哲鈞")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(.black)
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            // 右側按鈕
            HStack(spacing: 20) {
                // 客服按鈕
                Image(customerServiceIconName)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: IconSizeConfig.customerService,
                           height: IconSizeConfig.customerService)
                    .clipShape(Circle())
                    .blendMode(.multiply)
                
                // 掃描按鈕（使用 Asset）
                Image(scanIconName)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: IconSizeConfig.scan, height: IconSizeConfig.scan)
                    .blendMode(.multiply)
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
    }
}

// MARK: - 搜尋欄
struct SearchBar: View {
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 20))
                .foregroundColor(.gray)
            
            Text("搜尋 CUBE App 功能")
                .foregroundColor(Color(red: 0.6, green: 0.6, blue: 0.6))
                .font(.system(size: 17))
            
            Spacer()
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 14)
        .background(Color.white)
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color(red: 0.5, green: 0.7, blue: 0.85), lineWidth: 1.5)
        )
    }
}

// MARK: - 快捷功能區
struct QuickActionsSection: View {
    // 🔧 在這裡填入您的 4 個快捷功能圖片檔名（從 Assets）
    let transferIconName = "transfer"      // ⬅️ 轉帳圖標檔名
    let currencyIconName = "currency-icon"      // ⬅️ 外幣買賣圖標檔名
    let paymentIconName = "payment-icon"        // ⬅️ 繳費圖標檔名
    let atmIconName = "atm-icon"                // ⬅️ 手機提款圖標檔名
    
    var body: some View {
        VStack(spacing: 14) {
            HStack(spacing: 0) {
                // 轉帳
                QuickActionButton(imageName: transferIconName, title: "轉帳")
                
                // 外幣買賣
                QuickActionButton(imageName: currencyIconName, title: "外幣買賣")
                
                // 繳費
                QuickActionButton(imageName: paymentIconName, title: "繳費")
                
                // 手機提款
                QuickActionButton(imageName: atmIconName, title: "手機提款")
            }
            
            // 分頁指示器
            HStack(spacing: 8) {
                Circle()
                    .fill(Color(red: 0.34, green: 0.73, blue: 0.58))
                    .frame(width: 8, height: 8)
                Circle()
                    .fill(Color.gray.opacity(0.25))
                    .frame(width: 8, height: 8)
            }
            .padding(.bottom, 4)
        }
        .padding(.top, 24)
        .padding(.bottom, 12)
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.04), radius: 8, x: 0, y: 2)
    }
}

struct QuickActionButton: View {
    let imageName: String
    let title: String
    
    var body: some View {
        VStack(spacing: 12) {
            // 使用 Assets 中的圖片，裁切為圓形並去背
            Image(imageName)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: IconSizeConfig.quickAction,
                       height: IconSizeConfig.quickAction)
                .clipShape(Circle())
                .blendMode(.multiply)
            
            Text(title)
                .font(.system(size: 15))
                .foregroundColor(.black)
        }
        .frame(maxWidth: .infinity)
    }
}

// MARK: - 促銷橫幅
struct PromotionalBanner: View {
    var body: some View {
        HStack(spacing: 6) {
            Image("Pointer")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: IconSizeConfig.pointer,
                       height: IconSizeConfig.pointer)
                .blendMode(.multiply)
            
            Text("簽帳卡綁LINE Pay，2%現金回饋無上限")
                .font(.system(size: 15))
                .foregroundColor(.black)
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(.gray)
        }
        .padding(.horizontal, 18)
        .padding(.vertical, 20)
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.04), radius: 8, x: 0, y: 2)
    }
}

// MARK: - 存款區塊
struct DepositSection: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // 標題列（在框外）
            HStack {
                HStack(spacing: 8) {
                    Text("存款")
                        .font(.system(size: 22, weight: .bold))
                        .foregroundColor(.black)
                    
                    Image("eye")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: IconSizeConfig.eye,
                               height: IconSizeConfig.eye)
                        .blendMode(.multiply)
                }
                
                Spacer()
                
                Text("查看帳務行事曆")
                    .font(.system(size: 15))
                    .foregroundColor(Color(red: 0.22, green: 0.75, blue: 0.55))
            }
            
            // 內容卡片（兩筆金額資訊）
            VStack(spacing: 12) {
                // 台幣總額（模糊效果）
                HStack(alignment: .center, spacing: 0) {
                    Text("臺幣總額")
                        .font(.system(size: 18))
                        .foregroundColor(.black)
                    
                    Spacer()
                    
                    // 模糊的金額顯示
                    HStack(spacing: 2) {
                        ForEach(0..<5) { _ in
                            Image("money")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: IconSizeConfig.money, height: IconSizeConfig.money)
                                .opacity(1.0)
                                .blendMode(.multiply)
                        }
                        Image(systemName: "chevron.right")
                            .font(.system(size: 15))
                            .foregroundColor(.gray)
                            .padding(.leading, 6)
                    }
                }
                
                Divider().padding(.vertical, 4)
                
                // 外幣總額（模糊效果）
                HStack(alignment: .center, spacing: 0) {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("外幣總額")
                            .font(.system(size: 18))
                            .foregroundColor(.black)
                        Text("(折合臺幣)")
                            .font(.system(size: 16))
                            .foregroundColor(.gray)
                    }
                    
                    Spacer()
                    
                    // 模糊的金額顯示
                    HStack(spacing: 2) {
                        ForEach(0..<5) { _ in
                            Image("money")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: IconSizeConfig.money, height: IconSizeConfig.money)
                                .opacity(1.0)
                                .blendMode(.multiply)
                        }
                        Image(systemName: "chevron.right")
                            .font(.system(size: 15))
                            .foregroundColor(.gray)
                            .padding(.leading, 6)
                    }
                }
            }
            .padding(20)
            .background(Color.white)
            .cornerRadius(16)
            .shadow(color: .black.opacity(0.04), radius: 8, x: 0, y: 2)
        }
    }
}


// MARK: - 信用卡區塊
struct CreditCardSection: View {
    let cubeLogoName: String? = "cube-logo"
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // 標題（在框外）
            Text("信用卡/簽帳金融卡")
                .font(.system(size: 22, weight: .bold))
                .foregroundColor(.black)
            
            // 卡片 1：CUBE 權益方案
            HStack(spacing: 12) {
                if let logoName = cubeLogoName {
                    Image(logoName)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: IconSizeConfig.cubeLogo,
                               height: IconSizeConfig.cubeLogo)
                        .blendMode(.multiply)
                } else {
                    ZStack {
                        RoundedRectangle(cornerRadius: 6)
                            .fill(Color.black)
                            .frame(width: 32, height: 32)
                        Image(systemName: "square.grid.2x2.fill")
                            .font(.system(size: 16))
                            .foregroundColor(.white)
                    }
                }
                
                Text("CUBE 權益方案")
                    .font(.system(size: 17))
                    .foregroundColor(.black)
                
                Spacer()
                
                Text("集精選")
                    .font(.system(size: 15))
                    .foregroundColor(.black)
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(.gray)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
            .background(Color.white)
            .cornerRadius(16)
            .shadow(color: .black.opacity(0.04), radius: 8, x: 0, y: 2)
            
            // 卡片 2：信用卡消費明細
            VStack(alignment: .leading, spacing: 8) {
                HStack(spacing: 0) {
                    Text("信用卡消費明細")
                        .font(.system(size: 17))
                        .foregroundColor(.black)
                    
                    Spacer()
                    
                    Text("$3,029")
                        .font(.system(size: 24, weight: .semibold))
                        .foregroundColor(.black)
                    
                    Image(systemName: "chevron.right")
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundColor(.gray)
                        .padding(.leading, 8)
                }
                
                Text("剩餘可用額度 -$954")
                    .font(.system(size: 15))
                    .foregroundColor(.gray)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
            .background(Color.white)
            .cornerRadius(16)
            .shadow(color: .black.opacity(0.04), radius: 8, x: 0, y: 2)
        }
    }
}

// MARK: - 底部 TabBar
struct BottomTabBar: View {
    @State private var selectedTab = 0
    
    var body: some View {
        HStack(spacing: 0) {
            TabBarItem(
                icon: "dollarsign.circle",
                title: "帳務總覽",
                isSelected: selectedTab == 0,
                hasNotification: false
            )
            .onTapGesture { selectedTab = 0 }
            
            TabBarItem(
                icon: "chart.line.uptrend.xyaxis",
                title: "投資",
                isSelected: selectedTab == 1,
                hasNotification: true
            )
            .onTapGesture { selectedTab = 1 }
            
            TabBarItem(
                icon: "banknote",
                title: "貸款",
                isSelected: selectedTab == 2,
                hasNotification: false,
                customImageName: "loan-icon"
            )
            .onTapGesture { selectedTab = 2 }
            
            TabBarItem(
                icon: "umbrella",
                title: "保險",
                isSelected: selectedTab == 3,
                hasNotification: false
            )
            .onTapGesture { selectedTab = 3 }
            
            TabBarItem(
                icon: "line.3.horizontal",
                title: "更多",
                isSelected: selectedTab == 4,
                hasNotification: true
            )
            .onTapGesture { selectedTab = 4 }
        }
        .padding(.top, 10)
        .padding(.bottom, 24)
        .background(Color.white)
        .shadow(color: .black.opacity(0.08), radius: 8, x: 0, y: -2)
    }
}

struct TabBarItem: View {
    let icon: String
    let title: String
    let isSelected: Bool
    let hasNotification: Bool
    // 支援自訂 Asset 圖片，設為 nil 則使用 SF Symbol
    var customImageName: String? = nil
    
    var body: some View {
        VStack(spacing: 4) {
            ZStack(alignment: .topTrailing) {
                if let customName = customImageName {
                    // 使用 Asset 自訂圖片（multiply 去白色背景）
                    Image(customName)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: IconSizeConfig.loanIcon,
                               height: IconSizeConfig.loanIcon)
                        .blendMode(.multiply)
                } else {
                    // 使用 SF Symbol
                    Image(systemName: icon)
                        .font(.system(size: 24))
                        .foregroundColor(isSelected ? Color(red: 0.34, green: 0.73, blue: 0.58) : .gray)
                }
                
                // 橘色通知點
                if hasNotification {
                    Circle()
                        .fill(Color.orange)
                        .frame(width: 8, height: 8)
                        .offset(x: 6, y: -2)
                }
            }
            
            Text(title)
                .font(.system(size: 11))
                .foregroundColor(isSelected ? Color(red: 0.34, green: 0.73, blue: 0.58) : .gray)
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview("完整畫面") {
    ContentView()
}

#Preview("頂部導航") {
    TopNavigationBar()
        .previewLayout(.sizeThatFits)
}

#Preview("快捷功能") {
    QuickActionsSection()
        .padding()
        .background(Color(red: 0.92, green: 0.95, blue: 0.96))
        .previewLayout(.sizeThatFits)
}

