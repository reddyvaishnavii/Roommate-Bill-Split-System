
import tkinter as tk
from tkinter import ttk, messagebox, simpledialog
from tkinter.simpledialog import Dialog
from datetime import datetime
from db_connect import get_connection

APP_BG = "#fefbf6"
CARD_BG = "#fff9f2"
BTN_ADD = "#8de39a"
BTN_EDIT = "#7ec8ff"
BTN_DEL = "#ff9aa2"
BTN_SECONDARY = "#a0c4ff"
TEXT = "#1f2937"

def styled_button(master, text, cmd, color="#e5e7eb"):
    btn = tk.Button(master, text=text, command=cmd, bg=color, fg=TEXT,
                    font=("Segoe UI", 10, "bold"), relief="flat", bd=0, width=16, pady=6)
    btn.bind("<Enter>", lambda e: btn.configure(bg="#d1d5db"))
    btn.bind("<Leave>", lambda e: btn.configure(bg=color))
    return btn

def set_tree_columns(tree: ttk.Treeview, cols):
    tree["columns"] = cols
    tree["show"] = "headings"
    for c in cols:
        tree.heading(c, text=c)
        tree.column(c, width=140 if c == "Name" else 120, anchor="center")

def get_selected_row(tree: ttk.Treeview):
    sel = tree.selection()
    if not sel:
        messagebox.showwarning("Select a row", "Please select a row first.")
        return None
    return tree.item(sel[0], "values")

def exec_sql(query, params=None, many=False):
    conn = get_connection()
    try:
        cur = conn.cursor()
        if not many:
            cur.execute(query, params or ())
        else:
            cur.executemany(query, params or [])
        conn.commit()
        return cur
    finally:
        conn.close()

def fetch_all(query, params=None):
    conn = get_connection()
    try:
        cur = conn.cursor()
        cur.execute(query, params or ())
        return cur.fetchall()
    finally:
        conn.close()

# ---------- Dialogs ----------
class RoommateEditDialog(Dialog):
    def __init__(self, parent, title, initial):
        self.initial = initial  # tuple or None
        super().__init__(parent, title)

    def body(self, master):
        row = 0
        labels = ["First Name", "Last Name", "Email", "Phone",
                  "DOB (YYYY-MM-DD)", "Room ID", "Lease ID"]
        for i, lbl in enumerate(labels):
            tk.Label(master, text=lbl).grid(row=i, column=0, sticky="w", padx=6, pady=6)

        self.first = tk.Entry(master, width=30); self.first.grid(row=row, column=1, padx=6, pady=6); row+=1
        self.last  = tk.Entry(master, width=30); self.last.grid(row=row, column=1, padx=6, pady=6); row+=1
        self.email = tk.Entry(master, width=30); self.email.grid(row=row, column=1, padx=6, pady=6); row+=1
        self.phone = tk.Entry(master, width=30); self.phone.grid(row=row, column=1, padx=6, pady=6); row+=1
        self.dob   = tk.Entry(master, width=30); self.dob.grid(row=row, column=1, padx=6, pady=6); row+=1
        self.room  = tk.Entry(master, width=30); self.room.grid(row=row, column=1, padx=6, pady=6); row+=1
        self.lease = tk.Entry(master, width=30); self.lease.grid(row=row, column=1, padx=6, pady=6); row+=1

        if self.initial:
            # (Roommate_id, First_name, Last_name, Email_id, Phone_no, Joined_at, DOB, Room_id, Lease_id)
            self.first.insert(0, self.initial[1] or "")
            self.last.insert(0, self.initial[2] or "")
            self.email.insert(0, self.initial[3] or "")
            self.phone.insert(0, self.initial[4] or "")
            self.dob.insert(0, (self.initial[6] or ""))
            self.room.insert(0, ("" if self.initial[7] in (None, "None", "") else str(self.initial[7])))
            self.lease.insert(0, ("" if self.initial[8] in (None, "None", "") else str(self.initial[8])))
        return self.first

    def validate(self):
        # Required
        if not self.first.get().strip() or not self.last.get().strip():
            messagebox.showerror("Validation", "First and Last Name are required."); return False
        if not self.email.get().strip() or not self.phone.get().strip():
            messagebox.showerror("Validation", "Email and Phone are required."); return False
        # DOB
        dob_txt = self.dob.get().strip()
        try:
            datetime.strptime(dob_txt, "%Y-%m-%d")
        except ValueError:
            messagebox.showerror("Validation", "DOB must be YYYY-MM-DD."); return False
        # Room & Lease IDs must be ints
        try:
            int(self.room.get().strip())
            int(self.lease.get().strip())
        except ValueError:
            messagebox.showerror("Validation", "Room ID and Lease ID must be integers."); return False
        return True

    def apply(self):
        self.result = {
            "First_name": self.first.get().strip(),
            "Last_name": self.last.get().strip(),
            "Email_id": self.email.get().strip(),
            "Phone_no": self.phone.get().strip(),
            "DOB": self.dob.get().strip(),
            "Room_id": int(self.room.get().strip()),
            "Lease_id": int(self.lease.get().strip()),
        }

class BillEditDialog(Dialog):
    def __init__(self, parent, title, initial):
        self.initial = initial
        super().__init__(parent, title)

    def body(self, master):
        tk.Label(master, text="Bill Type").grid(row=0, column=0, sticky="w", padx=6, pady=6)
        tk.Label(master, text="Bill Date (YYYY-MM-DD)").grid(row=1, column=0, sticky="w", padx=6, pady=6)
        tk.Label(master, text="Amount").grid(row=2, column=0, sticky="w", padx=6, pady=6)
        tk.Label(master, text="Status").grid(row=3, column=0, sticky="w", padx=6, pady=6)

        self.btype = tk.Entry(master, width=30); self.btype.grid(row=0, column=1, padx=6, pady=6)
        self.bdate = tk.Entry(master, width=30); self.bdate.grid(row=1, column=1, padx=6, pady=6)
        self.amt   = tk.Entry(master, width=30); self.amt.grid(row=2, column=1, padx=6, pady=6)
        self.stat  = tk.Entry(master, width=30); self.stat.grid(row=3, column=1, padx=6, pady=6)

        if self.initial:
            # (Bill_id, Bill_type, Bill_date, Total_amount, Status, Room_id)
            self.btype.insert(0, self.initial[1] or "")
            self.bdate.insert(0, self.initial[2] or "")
            self.amt.insert(0, self.initial[3] or "")
            self.stat.insert(0, self.initial[4] or "")
        return self.btype

    def validate(self):
        try:
            datetime.strptime(self.bdate.get().strip(), "%Y-%m-%d")
        except ValueError:
            messagebox.showerror("Validation", "Bill date must be YYYY-MM-DD."); return False
        try:
            float(self.amt.get().strip())
        except ValueError:
            messagebox.showerror("Validation", "Amount must be a number."); return False
        return True

    def apply(self):
        self.result = {
            "Bill_type": self.btype.get().strip(),
            "Bill_date": self.bdate.get().strip(),
            "Total_amount": self.amt.get().strip(),
            "Status": self.stat.get().strip() or "Pending",
        }

class PaymentEditDialog(Dialog):
    def __init__(self, parent, title, initial):
        self.initial = initial
        super().__init__(parent, title)

    def body(self, master):
        tk.Label(master, text="Amount Paid").grid(row=0, column=0, sticky="w", padx=6, pady=6)
        tk.Label(master, text="Method (Cash/Card/UPI)").grid(row=1, column=0, sticky="w", padx=6, pady=6)

        self.amt   = tk.Entry(master, width=30); self.amt.grid(row=0, column=1, padx=6, pady=6)
        self.method = tk.Entry(master, width=30); self.method.grid(row=1, column=1, padx=6, pady=6)

        if self.initial:
            # (Payment_id, Amount_paid, Method_of_payment, Paid_at, Roommate_id, TransactionRef, Bill_id)
            self.amt.insert(0, self.initial[1] or "")
            self.method.insert(0, self.initial[2] or "")
        return self.amt

    def validate(self):
        try:
            float(self.amt.get().strip())
        except ValueError:
            messagebox.showerror("Validation", "Amount must be a number."); return False
        return True

    def apply(self):
        self.result = {
            "Amount_paid": self.amt.get().strip(),
            "Method_of_payment": self.method.get().strip(),
        }

# ---------- Root window & notebook ----------
root = tk.Tk()
root.title("💰 Roommate Expense Manager")
root.geometry("1280x800")
root.config(bg=APP_BG)

nb = ttk.Notebook(root)
nb.pack(fill="both", expand=True, padx=12, pady=12)

roommates_tab = tk.Frame(nb, bg=CARD_BG); nb.add(roommates_tab, text="Roommates")
bills_tab     = tk.Frame(nb, bg=CARD_BG); nb.add(bills_tab, text="Bills")
payments_tab  = tk.Frame(nb, bg=CARD_BG); nb.add(payments_tab, text="Payments")
splits_tab    = tk.Frame(nb, bg=CARD_BG); nb.add(splits_tab, text="Split Details")
balances_tab  = tk.Frame(nb, bg=CARD_BG); nb.add(balances_tab, text="Balances")

# ---------- Roommates Tab ----------
rm_toolbar = tk.Frame(roommates_tab, bg=CARD_BG); rm_toolbar.pack(fill="x", pady=8)
rm_table = ttk.Treeview(roommates_tab); rm_table.pack(fill="both", expand=True, padx=10, pady=10)
set_tree_columns(rm_table, ("Roommate_id","First_name","Last_name","Email_id","Phone_no","Joined_at","DOB","Room_id","Lease_id"))

def refresh_roommates():
    for i in rm_table.get_children():
        rm_table.delete(i)
    rows = fetch_all("""
        SELECT
            Roommate_id,
            First_name,
            Last_name,
            Email_id,
            Phone_no,
            Joined_at,
            COALESCE(DOB, '') AS DOB,
            COALESCE(CAST(Room_id AS CHAR), '') AS Room_id,
            COALESCE(CAST(Lease_id AS CHAR), '') AS Lease_id
        FROM Roommate
        ORDER BY Roommate_id;
    """)
    for r in rows:
        rm_table.insert("", "end", values=r)

# def fix_nulls_roommates():
#     # Set safe defaults for any NULL fields so UI won't show 'None' and future edits have values.
#     # You can change defaults here if needed.
#     default_dob = "2000-01-01"
#     default_room = 101
#     default_lease = 1
#     exec_sql("""
#         UPDATE Roommate
#         SET DOB = COALESCE(DOB, %s),
#             Room_id = COALESCE(Room_id, %s),
#             Lease_id = COALESCE(Lease_id, %s)
#         WHERE DOB IS NULL OR Room_id IS NULL OR Lease_id IS NULL;
#     """, (default_dob, default_room, default_lease))
#     refresh_roommates()
#     messagebox.showinfo("Fixed", "Filled missing DOB/Room/Lease with defaults. You can Edit to adjust.")

def add_roommate():
    dlg = RoommateEditDialog(root, "Add Roommate", None)
    if not getattr(dlg, "result", None): return
    d = dlg.result
    exec_sql("""
        INSERT INTO Roommate (First_name, Last_name, Email_id, Phone_no, Joined_at, DOB, Room_id, Lease_id)
        VALUES (%s, %s, %s, %s, %s, %s, %s, %s);
    """, (d["First_name"], d["Last_name"], d["Email_id"], d["Phone_no"],
          datetime.now().date(), d["DOB"], d["Room_id"], d["Lease_id"]))
    refresh_roommates()

def edit_roommate():
    row = get_selected_row(rm_table)
    if not row: return
    dlg = RoommateEditDialog(root, "Edit Roommate", row)
    if not getattr(dlg, "result", None): return
    d = dlg.result
    exec_sql("""
        UPDATE Roommate
        SET First_name=%s, Last_name=%s, Email_id=%s, Phone_no=%s, DOB=%s, Room_id=%s, Lease_id=%s
        WHERE Roommate_id=%s;
    """, (d["First_name"], d["Last_name"], d["Email_id"], d["Phone_no"],
          d["DOB"], d["Room_id"], d["Lease_id"], row[0]))
    refresh_roommates()

def delete_roommate():
    row = get_selected_row(rm_table)
    if not row: return
    rid = row[0]
    if not messagebox.askyesno("Confirm delete", f"Delete roommate #{rid}? This will remove related splits and payments."):
        return
    # manual cascade
    exec_sql("DELETE FROM Payment WHERE Roommate_id=%s;", (rid,))
    exec_sql("DELETE FROM SplitDetail WHERE Roommate_id=%s;", (rid,))
    exec_sql("DELETE FROM Roommate WHERE Roommate_id=%s;", (rid,))
    refresh_roommates()

styled_button(rm_toolbar, "Show Roommates", refresh_roommates, BTN_SECONDARY).pack(side="left", padx=6)
#styled_button(rm_toolbar, "Fix Nulls", fix_nulls_roommates, "#ffd166").pack(side="left", padx=6)
styled_button(rm_toolbar, "Add", add_roommate, BTN_ADD).pack(side="left", padx=6)
styled_button(rm_toolbar, "Edit", edit_roommate, BTN_EDIT).pack(side="left", padx=6)
styled_button(rm_toolbar, "Delete", delete_roommate, BTN_DEL).pack(side="left", padx=6)

# ---------- Bills Tab ----------
bl_toolbar = tk.Frame(bills_tab, bg=CARD_BG); bl_toolbar.pack(fill="x", pady=8)
bl_table = ttk.Treeview(bills_tab); bl_table.pack(fill="both", expand=True, padx=10, pady=10)
set_tree_columns(bl_table, ("Bill_id","Bill_type","Bill_date","Total_amount","Status","Room_id"))

def refresh_bills():
    for i in bl_table.get_children():
        bl_table.delete(i)
    rows = fetch_all("""
        SELECT Bill_id, Bill_type, Bill_date, Total_amount, Status, Room_id
        FROM Bill ORDER BY Bill_id;
    """)
    for r in rows:
        bl_table.insert("", "end", values=r)

def add_bill():
    dlg = BillEditDialog(root, "Add Bill", None)
    if not getattr(dlg, "result", None): return
    d = dlg.result
    room_id = simpledialog.askinteger("Room", "Enter Room ID for this bill:")
    if not room_id: return
    exec_sql("""
        INSERT INTO Bill (Bill_type, Bill_date, Total_amount, Status, Room_id)
        VALUES (%s, %s, %s, %s, %s);
    """, (d["Bill_type"], d["Bill_date"], d["Total_amount"], d["Status"] or "Pending", room_id))
    refresh_bills()

def edit_bill():
    row = get_selected_row(bl_table)
    if not row: return
    dlg = BillEditDialog(root, "Edit Bill", row)
    if not getattr(dlg, "result", None): return
    d = dlg.result
    exec_sql("""
        UPDATE Bill SET Bill_type=%s, Bill_date=%s, Total_amount=%s, Status=%s
        WHERE Bill_id=%s;
    """, (d["Bill_type"], d["Bill_date"], d["Total_amount"], d["Status"], row[0]))
    refresh_bills()

def delete_bill():
    row = get_selected_row(bl_table)
    if not row: return
    bid = row[0]
    if not messagebox.askyesno("Confirm delete", f"Delete bill #{bid}? This will remove related splits & payments."):
        return
    exec_sql("DELETE FROM Payment WHERE Bill_id=%s;", (bid,))
    exec_sql("DELETE FROM SplitDetail WHERE Bill_id=%s;", (bid,))
    exec_sql("DELETE FROM Bill WHERE Bill_id=%s;", (bid,))
    refresh_bills()

styled_button(bl_toolbar, "Show Bills", refresh_bills, BTN_SECONDARY).pack(side="left", padx=6)
styled_button(bl_toolbar, "Add", add_bill, BTN_ADD).pack(side="left", padx=6)
styled_button(bl_toolbar, "Edit", edit_bill, BTN_EDIT).pack(side="left", padx=6)
styled_button(bl_toolbar, "Delete", delete_bill, BTN_DEL).pack(side="left", padx=6)

# ---------- Payments Tab ----------
py_toolbar = tk.Frame(payments_tab, bg=CARD_BG); py_toolbar.pack(fill="x", pady=8)
py_table = ttk.Treeview(payments_tab); py_table.pack(fill="both", expand=True, padx=10, pady=10)
set_tree_columns(py_table, ("Payment_id","Amount_paid","Method_of_payment","Paid_at","Roommate_id","TransactionRef","Bill_id"))

def refresh_payments():
    for i in py_table.get_children():
        py_table.delete(i)
    rows = fetch_all("""
        SELECT Payment_id, Amount_paid, Method_of_payment, Paid_at, Roommate_id, TransactionRef, Bill_id
        FROM Payment ORDER BY Payment_id;
    """)
    for r in rows:
        py_table.insert("", "end", values=r)

def add_payment():
    dlg = PaymentEditDialog(root, "Add Payment", None)
    if not getattr(dlg, "result", None): return
    d = dlg.result
    rm_id = simpledialog.askinteger("Roommate", "Roommate ID:")
    if not rm_id: return
    bill_id = simpledialog.askinteger("Bill", "Bill ID:")
    if not bill_id: return
    txn = simpledialog.askstring("Transaction Ref", "Enter Transaction Ref (optional):") or ""
    exec_sql("""
        INSERT INTO Payment (Amount_paid, Method_of_payment, Paid_at, Roommate_id, TransactionRef, Bill_id)
        VALUES (%s, %s, %s, %s, %s, %s);
    """, (d["Amount_paid"], d["Method_of_payment"], datetime.now().date(), rm_id, txn, bill_id))
    refresh_payments()

def edit_payment():
    row = get_selected_row(py_table)
    if not row: return
    dlg = PaymentEditDialog(root, "Edit Payment", row)
    if not getattr(dlg, "result", None): return
    d = dlg.result
    exec_sql("""
        UPDATE Payment SET Amount_paid=%s, Method_of_payment=%s
        WHERE Payment_id=%s;
    """, (d["Amount_paid"], d["Method_of_payment"], row[0]))
    refresh_payments()

def delete_payment():
    row = get_selected_row(py_table)
    if not row: return
    pid = row[0]
    if not messagebox.askyesno("Confirm delete", f"Delete payment #{pid}? The balance will auto-recalculate."):
        return
    exec_sql("DELETE FROM Payment WHERE Payment_id=%s;", (pid,))
    refresh_payments()

styled_button(py_toolbar, "Show Payments", refresh_payments, BTN_SECONDARY).pack(side="left", padx=6)
styled_button(py_toolbar, "Add", add_payment, BTN_ADD).pack(side="left", padx=6)
styled_button(py_toolbar, "Edit", edit_payment, BTN_EDIT).pack(side="left", padx=6)
styled_button(py_toolbar, "Delete", delete_payment, BTN_DEL).pack(side="left", padx=6)

# ---------- Split Details (Read-only) ----------
sp_toolbar = tk.Frame(splits_tab, bg=CARD_BG); sp_toolbar.pack(fill="x", pady=8)
sp_table = ttk.Treeview(splits_tab); sp_table.pack(fill="both", expand=True, padx=10, pady=10)
set_tree_columns(sp_table, ("Split_id","Bill_id","Roommate_id","Split_type","Computed_share","Share","Date_assigned","Status"))

def refresh_splits():
    for i in sp_table.get_children():
        sp_table.delete(i)
    rows = fetch_all("""
        SELECT Split_id, Bill_id, Roommate_id, Split_type, Computed_share, Share, Date_assigned, Status
        FROM SplitDetail ORDER BY Split_id;
    """)
    for r in rows:
        sp_table.insert("", "end", values=r)

styled_button(sp_toolbar, "Show Split Details", refresh_splits, BTN_SECONDARY).pack(side="left", padx=6)

# ---------- Balances Tab ----------
bal_toolbar = tk.Frame(balances_tab, bg=CARD_BG); bal_toolbar.pack(fill="x", pady=8)
bal_table = ttk.Treeview(balances_tab); bal_table.pack(fill="both", expand=True, padx=10, pady=10)
set_tree_columns(bal_table, ("Name","Total Paid","Total Share","Balance"))

def refresh_balances():
    for i in bal_table.get_children():
        bal_table.delete(i)
    rows = fetch_all("""
        SELECT CONCAT(r.First_name, ' ', r.Last_name) AS Name,
               COALESCE(SUM(p.Amount_paid), 0) AS TotalPaid,
               COALESCE(SUM(COALESCE(sd.Share, sd.Computed_share)), 0) AS TotalShare,
               COALESCE(SUM(p.Amount_paid), 0) - COALESCE(SUM(COALESCE(sd.Share, sd.Computed_share)), 0) AS Balance
        FROM Roommate r
        LEFT JOIN Payment p ON p.Roommate_id = r.Roommate_id
        LEFT JOIN SplitDetail sd ON sd.Roommate_id = r.Roommate_id
        GROUP BY r.Roommate_id, r.First_name, r.Last_name
        ORDER BY r.First_name, r.Last_name;
    """)
    for name, paid, share, bal in rows:
        bal_table.insert("", "end", values=(name, f"{paid:.2f}", f"{share:.2f}", f"{bal:.2f}"))

styled_button(bal_toolbar, "Show Balances", refresh_balances, BTN_SECONDARY).pack(side="left", padx=6)

# ---------- Start ----------
root.after(300, refresh_roommates)
root.mainloop()
