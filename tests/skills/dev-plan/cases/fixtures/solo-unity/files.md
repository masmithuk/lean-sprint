Assets/Scripts/PlayerHealth.cs: MonoBehaviour. `int Current`, `const int Max = 100`, `event Action<int> Changed` (never raised), `void Heal(int amount)` adds amount to Current, no cap.
Assets/Scripts/HealthPotion.cs: MonoBehaviour implementing `IPickup`. `void OnTriggerEnter2D(Collider2D other)` body empty.
Assets/Scripts/HealthBar.cs: MonoBehaviour. `Image fill`. `void OnHealthChanged(int current)` body empty. Subscribes to `PlayerHealth.Changed` in `OnEnable`.
