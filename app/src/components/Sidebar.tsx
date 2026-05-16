export function Sidebar({ models, activeId, onSelect }) {
  return (
    <div className="sidebar">
      {models.map(m => (
        <div
          key={m.id}
          className={m.id === activeId ? 'active' : ''}
          onClick={() => onSelect(m.id)}
        >
          {m.name}
        </div>
      ))}
    </div>
  );
}