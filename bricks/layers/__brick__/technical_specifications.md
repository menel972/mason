# {{name}}

{{name}} project is developped based on a cutom architecture names Clean Reactive MVVM.

```markdown
![Architecture Diagram](assets/architecture.png)
```

**Services**: Handle network calls.\
**UseCases**: Business logic. Consume services and provide data in its usage format.\
**Managers**: Store and provide globally used data.\
**ViewModels**: Consume and provide data from UseCases or Managers to the View.\
**Views**: UI, user interactions.\

## Data Flow

**Managers ↔ ViewModels**
Managers are accessible via a ServiceLocator system. When a Manager modifies its data, it emits to an EventBus providing a stream. Each ViewModel listening to this stream can then update itself with the new data.

**View ↔ View**
Navigation between views is handled using the GoRouter package.
