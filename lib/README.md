# Flutter Avatar Connex 架構說明

## 專案架構概述

本專案採用基於 MVVM (Model-View-ViewModel) 的架構設計，結合 Riverpod 進行狀態管理，主要包含以下幾個核心組件：

### 核心組件

1. **Page (View)**：UI 層，負責畫面的呈現和用戶交互
2. **ViewModel**：業務邏輯層，處理 UI 相關的業務邏輯，管理 UI 狀態
3. **State**：狀態類，保存 UI 所需的數據狀態
4. **Repository**：數據層，負責數據的獲取、處理和持久化

## Template 相關組件分析

專案中的 Template 相關組件展示了一個完整的頁面實現範例，包括：

### 1. TemplatePage (View)

- 位置：`lib/features/template/template_page.dart`
- 功能：呈現計數器頁面的 UI，包括標題、計數顯示、增減按鈕和登出功能
- 特點：
  - 使用 `ConsumerWidget` 訂閱 Riverpod 提供的狀態
  - 通過 `ref.watch` 觀察 ViewModel 的狀態變化
  - 通過 `ref.read` 調用 ViewModel 和 Repository 的方法
  - 使用 Key 標識重要元素，便於 UI 測試

### 2. TemplateViewModel

- 位置：`lib/features/template/template_viewmodel.dart`
- 功能：管理 Template 頁面的業務邏輯和狀態
- 特點：
  - 繼承 `StateNotifier<TemplateState>`，管理和更新 UI 狀態
  - 通過 Repository 獲取和修改數據
  - 處理異步操作和錯誤情況
  - 提供 `increment` 和 `decrement` 等業務方法
  - 使用 `StateNotifierProvider` 將 ViewModel 暴露給 UI

### 3. TemplateState

- 位置：`lib/features/template/template_state.dart`
- 功能：定義 Template 頁面的狀態數據結構
- 特點：
  - 不可變（immutable）數據類，保證狀態的一致性
  - 提供 `copyWith` 方法用於創建新的狀態實例
  - 包含 `count` 和 `isLoading` 等狀態屬性

### 4. TemplateRepository

- 接口：`lib/repositories/template/template_repository.dart`
- 實現：`lib/repositories/template/template_repository_impl.dart`
- 功能：處理計數器相關的數據操作
- 特點：
  - 定義抽象接口，便於測試和替換實現
  - 實現類處理具體的數據操作邏輯
  - 通過 Provider 提供單例實例
  - Repository 可以被多個 ViewModel 共享，代表業務領域

## 如何新增頁面

要新增一個頁面，請按照以下步驟操作：

### 1. 創建 State 類

```dart
// lib/features/your_feature/your_feature_state.dart
class YourFeatureState {
  const YourFeatureState({
    required this.someData,
    this.isLoading = false,
  });

  final SomeDataType someData;
  final bool isLoading;

  YourFeatureState copyWith({
    SomeDataType? someData,
    bool? isLoading,
  }) {
    return YourFeatureState(
      someData: someData ?? this.someData,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
```

### 2. 創建或使用已有的 Repository

如果需要新的數據領域：

```dart
// lib/repositories/your_domain/your_repository.dart
abstract class YourRepository {
  Future<SomeDataType> getSomeData();
  Future<void> updateSomeData(SomeDataType data);
  // 其他數據操作方法...
}

// lib/repositories/your_domain/your_repository_impl.dart
class YourRepositoryImpl implements YourRepository {
  @override
  Future<SomeDataType> getSomeData() async {
    // 實現數據獲取邏輯
  }
  
  @override
  Future<void> updateSomeData(SomeDataType data) async {
    // 實現數據更新邏輯
  }
  
  // 其他方法實現...
}

final yourRepositoryProvider = Provider<YourRepository>((ref) {
  return YourRepositoryImpl();
});
```

### 3. 創建 ViewModel

```dart
// lib/features/your_feature/your_feature_viewmodel.dart
class YourFeatureViewModel extends StateNotifier<YourFeatureState> {
  YourFeatureViewModel(this._repository) : super(const YourFeatureState(someData: initialValue)) {
    _loadData();
  }
  
  final YourRepository _repository;

  Future<void> _loadData() async {
    state = state.copyWith(isLoading: true);
    try {
      final data = await _repository.getSomeData();
      state = state.copyWith(someData: data, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false);
      // 錯誤處理...
    }
  }

  Future<void> someAction() async {
    // 實現業務邏輯...
  }
}

final yourFeatureViewModelProvider = StateNotifierProvider<YourFeatureViewModel, YourFeatureState>((ref) {
  final repository = ref.watch(yourRepositoryProvider);
  return YourFeatureViewModel(repository);
});
```

### 4. 創建 Page (UI)

```dart
// lib/features/your_feature/your_feature_page.dart
class YourFeaturePage extends ConsumerWidget {
  const YourFeaturePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(yourFeatureViewModelProvider);
    final viewModel = ref.read(yourFeatureViewModelProvider.notifier);
    
    return Scaffold(
      appBar: AppBar(
        title: Text('Your Feature', key: const Key('your_feature_title')),
      ),
      body: state.isLoading
          ? const CircularProgressIndicator()
          : YourContentWidget(data: state.someData),
      floatingActionButton: FloatingActionButton(
        key: const Key('action_button'),
        onPressed: () => viewModel.someAction(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
```

### 5. 添加路由

在路由配置中添加新頁面：

```dart
// lib/app/router.dart 或類似文件
GoRoute(
  path: '/your-feature',
  builder: (context, state) => const YourFeaturePage(),
),
```

### 6. 添加測試

為新頁面添加單元測試和 UI 測試：

```dart
// test/features/your_feature/your_feature_page_test.dart
void main() {
  group('YourFeaturePage UI Tests', () {
    testWidgets('renders correctly', (tester) async {
      // 設置測試環境，包括 mock 對象和 provider 覆蓋
      // 測試 UI 渲染和交互
    });
  });
}
```

## 最佳實踐

1. **關注點分離**：保持 UI、業務邏輯和數據操作的清晰分離
2. **測試驅動開發**：為每個組件編寫測試，確保功能正確性
3. **命名一致性**：遵循統一的命名規範，提高代碼可讀性
4. **狀態不可變性**：確保狀態對象是不可變的，通過 `copyWith` 創建新實例
5. **錯誤處理**：妥善處理異步操作中的錯誤情況
6. **UI 測試**：為 UI 元素添加 Key，便於測試識別
7. **依賴注入**：使用 Riverpod 進行依賴注入，便於測試和替換實現
