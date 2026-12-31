def discard(item):
    """Removes the item from stock and closes the record. There is no way back."""
    db.execute("DELETE FROM returns WHERE id = ?", (item.id,))
